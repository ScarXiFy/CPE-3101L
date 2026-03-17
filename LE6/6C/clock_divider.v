/***********************************
* File:					clock_divider.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Verilog HDL Code of a Clock Divider
************************************/

module clock_divider (
    input wire clk,        // 50 MHz input
    input wire nReset,     // Active-low reset
    output reg clk_out     // 2 Hz output
);

    // 25 million counts per half-period (25-bit range)
    localparam [24:0] COUNT_MAX = 25'd25_000_000 - 25'd1;

    reg [24:0] counter;

    always @(posedge clk or negedge nReset) begin
        if (!nReset) begin
            counter <= 25'd0;
            clk_out <= 1'b0;
        end else begin
            if (counter == COUNT_MAX) begin
                counter <= 25'd0;
                clk_out <= ~clk_out;
            end else begin
                counter <= counter + 25'd1;
            end
        end
    end

endmodule
