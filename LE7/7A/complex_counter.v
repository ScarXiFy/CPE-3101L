/***********************************
* File:					complex_counter.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Verilog HDL Code of a Complex 3-bit Counter (Moore FSM)
************************************/

module complex_counter (
    input  wire clk_n,    // negative-edge clock (use negedge clk in always)
    input  wire nRESET,   // synchronous active low reset (sampled on clock)
    input  wire M,        // mode select: 0 = binary, 1 = gray
    output reg  [2:0] COUNT
);

    reg [2:0] state, next_state;

    // Combinational next-state logic (Moore)
    always @(*) begin
        case (state)
            3'b000: next_state = (M) ? 3'b001 : 3'b001; // both start 000->001
            3'b001: next_state = (M) ? 3'b011 : 3'b010;
            3'b010: next_state = (M) ? 3'b110 : 3'b011;
            3'b011: next_state = (M) ? 3'b010 : 3'b100;
            3'b100: next_state = (M) ? 3'b000 : 3'b101;
            3'b101: next_state = (M) ? 3'b100 : 3'b110;
            3'b110: next_state = (M) ? 3'b111 : 3'b111;
            3'b111: next_state = (M) ? 3'b101 : 3'b000;
            default: next_state = 3'b000;
        endcase
    end

    // Sequential: negative-edge clock, synchronous active-low reset
    always @(negedge clk_n) begin
        if (~nRESET) begin
            state <= 3'b000;
        end else begin
            state <= next_state;
        end
    end

    // Moore output = state
    always @(*) begin
        COUNT = state;
    end

endmodule
