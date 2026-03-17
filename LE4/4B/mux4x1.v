/***********************************
* File:             mux4x1.v
* Author:           John Enrico Desalago Lauron
* Class:            CPE 3101L
* Group/Schedule:   Group 1 Fri 7:30 - 10:30 AM
* Description:      Verilog HDL Code of a parameterized n-bit 4x1 Multiplexer
************************************/

module mux4x1 #(
    parameter N = 4   // Parameter to set the data width (default = 4 bits)
)(
    input  [N-1:0] A, B, C, D,
    input  [1:0]   S,          
    output [N-1:0] Y           
);

    assign Y = (S == 2'b00) ? A :
               (S == 2'b01) ? B :
               (S == 2'b10) ? C : D;

endmodule
