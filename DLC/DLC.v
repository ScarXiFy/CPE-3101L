/***********************************************************************
* File:					DLC.v
* Author:				John Enrico D. Lauron & Cedric Vince M. Tan
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Verilog HDL Code of a Digital Lock Controller (DLC)
************************************************************************/

module DLC (
    input  wire CLK_50MHz,
    input  wire nRESET,
    input  wire X_raw,
    input  wire Y_raw,
    input  wire LOCK_raw,
    output wire UNLOCK,
    output wire GREEN,
    output wire [2:0] STATE_DEBUG
);

    // INPUT SIGNAL CONDITIONING
    wire LOCK = ~LOCK_raw;

    reg [23:0] clk_div = 0;
    wire clk_enable = (clk_div == 24'd12_499_999);
    
    always @(negedge CLK_50MHz or negedge nRESET) begin
        if (!nRESET) begin
            clk_div <= 0;
        end else begin
            if (clk_enable) begin
                clk_div <= 0;
            end else begin
                clk_div <= clk_div + 1;
            end
        end
    end

    // INPUT DEBOUNCING FOR SLIDE SWITCHES
    reg X_sync, Y_sync;
    reg X_deb, Y_deb;
    
    always @(negedge CLK_50MHz or negedge nRESET) begin
        if (!nRESET) begin
            X_sync <= 0;
            Y_sync <= 0;
            X_deb <= 0;
            Y_deb <= 0;
        end else if (clk_enable) begin
            X_sync <= X_raw;
            Y_sync <= Y_raw;
            X_deb <= X_sync;
            Y_deb <= Y_sync;
        end
    end

    // FSM STATE DEFINITIONS
    localparam S_IDLE      = 3'b000;  // Initial state
    localparam S_GOT_X     = 3'b001;  // Received first X
    localparam S_GOT_XY    = 3'b010;  // Received X→Y
    localparam S_GOT_XYX   = 3'b011;  // Received X→Y→X
    localparam S_GOT_XYXX  = 3'b100;  // Received X→Y→X→X
    localparam S_UNLOCKED  = 3'b101;  // Unlocked state
    
    reg [2:0] current_state;
    reg [2:0] next_state;
    
    reg X_at_unlock, Y_at_unlock;
    
    // FSM STATE REGISTER (with 4Hz clock enable)
    always @(negedge CLK_50MHz or negedge nRESET) begin
        if (!nRESET) begin
            current_state <= S_IDLE;
            X_at_unlock <= 0;
            Y_at_unlock <= 0;
        end else if (clk_enable) begin
            if (LOCK) begin
                current_state <= S_IDLE;
            end else begin
                current_state <= next_state;

                if (next_state == S_UNLOCKED) begin
                    X_at_unlock <= X_deb;
                    Y_at_unlock <= Y_deb;
                end
            end
        end
    end

    // FSM NEXT STATE LOGIC (combinational)
    always @(*) begin
        // Default: stay in current state
        next_state = current_state;
        
        case (current_state)
            // S_IDLE: Wait for first X
            S_IDLE: begin
                if (X_deb && !Y_deb) begin
                    next_state = S_GOT_X;
                end
            end
            
            // S_GOT_X: Wait for Y
            S_GOT_X: begin
                if (!X_deb && !Y_deb) begin
                    next_state = S_GOT_X;
                end else if (!X_deb && Y_deb) begin
                    next_state = S_GOT_XY;
                end else if (X_deb && !Y_deb) begin
                    next_state = S_IDLE;
                end else begin
                    next_state = S_IDLE;
                end
            end
            
            // S_GOT_XY: Wait for X
            S_GOT_XY: begin
                if (!X_deb && !Y_deb) begin
                    next_state = S_GOT_XY;
                end else if (X_deb && !Y_deb) begin
                    next_state = S_GOT_XYX;
                end else if (!X_deb && Y_deb) begin
                    next_state = S_IDLE;
                end else begin
                    next_state = S_IDLE;
                end
            end
            
            // S_GOT_XYX: Wait for second X
            S_GOT_XYX: begin
                if (!X_deb && !Y_deb) begin
                    next_state = S_GOT_XYX;
                end else if (X_deb && !Y_deb) begin
                    next_state = S_GOT_XYXX;
                end else if (!X_deb && Y_deb) begin
                    next_state = S_IDLE;
                end else begin
                    next_state = S_IDLE;
                end
            end
            
            // S_GOT_XYXX: Wait for final Y
            S_GOT_XYXX: begin
                if (!X_deb && !Y_deb) begin
                    next_state = S_GOT_XYXX;
                end else if (!X_deb && Y_deb) begin
                    next_state = S_UNLOCKED;
                end else if (X_deb && !Y_deb) begin
                    next_state = S_GOT_XYXX;
                end else begin
                    next_state = S_IDLE;
                end
            end
            
            // S_UNLOCKED: Remain unlocked until conditions change
            S_UNLOCKED: begin
                if (LOCK || (X_deb != X_at_unlock) || (Y_deb != Y_at_unlock)) begin
                    next_state = S_IDLE;
                end
            end
            
            default: begin
                next_state = S_IDLE;
            end
        endcase
    end

    // OUTPUT LOGIC
    reg unlock_reg, green_reg;
    
    always @(*) begin
        unlock_reg = 1'b0;
        green_reg = 1'b0;
        
        if (current_state == S_UNLOCKED) begin
            unlock_reg = 1'b1;
            green_reg = 1'b1;
        end
    end
    
    // Assign outputs
    assign UNLOCK = unlock_reg;
    assign GREEN = green_reg;

    // DEBUG SIGNALS
    assign STATE_DEBUG = current_state;
    
endmodule
