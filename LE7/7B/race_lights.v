/***********************************
* File:					race_lights.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Verilog HDL Code of a Race Lights Controller (Mealy FSM)
************************************/

module race_lights (
    input wire clk_n,       // negative-edge clock
    input wire nRESET_n,    // asynchronous active-low reset
    input wire START,       // start signal
    output reg RED,
    output reg YELLOW,
    output reg GREEN
);

    // ----------------------------------------------------
    // State encoding (Verilog-2001 compatible)
    // ----------------------------------------------------
    parameter S_RED        = 2'b00;
    parameter S_RED_WAIT1  = 2'b01;
    parameter S_YELLOW     = 2'b10;
    parameter S_GREEN      = 2'b11;

    reg [1:0] state, next_state;
    reg [2:0] counter;     // counts up to 3

    // ----------------------------------------------------
    // NEXT STATE LOGIC (Mealy)
    // ----------------------------------------------------
    always @(*) begin
        next_state = state;  // default
        
        case (state)
            S_RED: begin
                if (START)
                    next_state = S_RED_WAIT1;
                else
                    next_state = S_RED;
            end

            S_RED_WAIT1: begin
                if (counter >= 1)
                    next_state = S_YELLOW;
            end

            S_YELLOW: begin
                if (counter >= 1)
                    next_state = S_GREEN;
            end

            S_GREEN: begin
                if (counter >= 3)
                    next_state = S_RED;
            end

            default: next_state = S_RED;
        endcase
    end

    // ----------------------------------------------------
    // STATE REGISTER + COUNTER (asynchronous reset)
    // ----------------------------------------------------
    always @(negedge clk_n or negedge nRESET_n) begin
        if (!nRESET_n) begin
            state   <= S_RED;
            counter <= 0;
        end else begin
            if (state != next_state) begin
                state   <= next_state;
                counter <= 0;
            end else begin
                // increment counter only in timed states
                if ((state == S_RED_WAIT1  && counter < 3) ||
                    (state == S_YELLOW     && counter < 3) ||
                    (state == S_GREEN      && counter < 3))
                    counter <= counter + 1;
            end
        end
    end

    // ----------------------------------------------------
    // OUTPUT LOGIC
    // ----------------------------------------------------
    always @(*) begin
        RED    = 0;
        YELLOW = 0;
        GREEN  = 0;

        case (state)
            S_RED:        RED    = 1;
            S_RED_WAIT1:  RED    = 1;
            S_YELLOW:     YELLOW = 1;
            S_GREEN:      GREEN  = 1;
        endcase
    end

endmodule
