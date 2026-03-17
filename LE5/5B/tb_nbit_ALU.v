/***********************************
* File:					tb_nbit_ALU.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Testbench for n-Bit Arithmetic and Logic Unit (ALU)
************************************/
`timescale 1ns/1ps
module tb_nbit_ALU;
    parameter N = 4;
    reg  [N-1:0] A;
    reg  [N-1:0] B;
    reg  [2:0]   mode;
    wire [N-1:0] Y;
    wire         carry_borrow;

    nbit_ALU #(N) uut (
        .A(A),
        .B(B),
        .mode(mode),
        .Y(Y),
        .carry_borrow(carry_borrow)
    );

    initial begin
        $display("Time\tMode\tA\tB\tY\tcarry/borrow");
        mode = 3'b000; A = 4'd3; B = 4'd4; #10 $display("%0dns\t%03b\t%0d\t%0d\t%0d\t%b", $time, mode, A, B, Y, carry_borrow);
                     A = 4'd7; B = 4'd8; #10 $display("%0dns\t%03b\t%0d\t%0d\t%0d\t%b", $time, mode, A, B, Y, carry_borrow);
                     A = 4'd15; B = 4'd1; #10 $display("%0dns\t%03b\t%0d\t%0d\t%0d\t%b", $time, mode, A, B, Y, carry_borrow);

        mode = 3'b001; A = 4'd8; B = 4'd3; #10 $display("%0dns\t%03b\t%0d\t%0d\t%0d\t%b", $time, mode, A, B, Y, carry_borrow);
                     A = 4'd3; B = 4'd8; #10 $display("%0dns\t%03b\t%0d\t%0d\t%0d\t%b", $time, mode, A, B, Y, carry_borrow);
                     A = 4'd0; B = 4'd1; #10 $display("%0dns\t%03b\t%0d\t%0d\t%0d\t%b", $time, mode, A, B, Y, carry_borrow);

        mode = 3'b010; A = 4'b1100; B = 4'b1010; #10 $display("%0dns\t%03b\t%b\t%b\t%b\t%b", $time, mode, A, B, Y, carry_borrow);
                      A = 4'b1111; B = 4'b0000; #10 $display("%0dns\t%03b\t%b\t%b\t%b\t%b", $time, mode, A, B, Y, carry_borrow);
                      A = 4'b0101; B = 4'b0101; #10 $display("%0dns\t%03b\t%b\t%b\t%b\t%b", $time, mode, A, B, Y, carry_borrow);

        mode = 3'b011; A = 4'b1100; B = 4'b1010; #10 $display("%0dns\t%03b\t%b\t%b\t%b\t%b", $time, mode, A, B, Y, carry_borrow);

        mode = 3'b100; A = 4'b1100; B = 4'b1010; #10 $display("%0dns\t%03b\t%b\t%b\t%b\t%b", $time, mode, A, B, Y, carry_borrow);

        mode = 3'b101; A = 4'b0101; B = 4'b0000; #10 $display("%0dns\t%03b\t%b\t%b\t%b\t%b", $time, mode, A, B, Y, carry_borrow);

        mode = 3'b110; A = 4'd0; B = 4'd0; #10 $display("%0dns\t%03b\t%0d\t-\t%0d\t%b", $time, mode, A, Y, carry_borrow);
                      A = 4'd15; #10 $display("%0dns\t%03b\t%0d\t-\t%0d\t%b", $time, mode, A, Y, carry_borrow);

        mode = 3'b111; A = 4'd0; #10 $display("%0dns\t%03b\t%0d\t-\t%0d\t%b", $time, mode, A, Y, carry_borrow);
                      A = 4'd8;  #10 $display("%0dns\t%03b\t%0d\t-\t%0d\t%b", $time, mode, A, Y, carry_borrow);

        #10 $finish;
    end

endmodule
