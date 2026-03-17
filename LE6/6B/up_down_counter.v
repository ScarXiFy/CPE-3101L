/***********************************
* File:					up_down_counter.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Verilog HDL Code of an Up-down Counter
************************************/

module up_down_counter (
    input wire clk,
    input wire nReset,
    input wire Load,
    input wire Count_en,
    input wire Up,
    input wire [3:0] D,
    output reg [3:0] Q
);

always @(negedge clk or negedge nReset) begin
    if (!nReset)
        Q <= 4'b0000;
    else if (Load)
        Q <= D;
    else if (Count_en) begin
        if (Up)
            Q <= Q + 4'b0001;
        else
            Q <= Q - 4'b0001;
    end
end

endmodule
