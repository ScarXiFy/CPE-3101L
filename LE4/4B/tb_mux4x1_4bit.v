/************************************
* File:				tb_mux4x1_4bit.v
* Author:			John Enrico Desalago Lauron
* Class:				CPE3101L
* Group/Schedule:	Group 1 Fri 7:30 - 10:30 AM
* Description:		Testbench file for mux4x1.v (4-bit 4x1 Multiplexer)
*
************************************/

`timescale 1ns/1ps
module tb_mux4x1_4bit;

    reg  [3:0] A, B, C, D;
    reg  [1:0] S;
    wire [3:0] Y;

    // Instantiate with N=4
    mux4x1 #(4) uut (.A(A), .B(B), .C(C), .D(D), .S(S), .Y(Y));

    initial begin
        $display("Time\tS\tA\tB\tC\tD\t| Y");
        $monitor("%0t\t%b\t%b\t%b\t%b\t%b\t| %b", $time, S, A, B, C, D, Y);

        // Test case 1
        A=4'b0001; B=4'b0010; C=4'b0100; D=4'b1000;
        S=2'b00; #10;
        S=2'b01; #10;
        S=2'b10; #10;
        S=2'b11; #10;

        // Test case 2
        A=4'b1111; B=4'b0000; C=4'b1010; D=4'b0101;
        S=2'b00; #10;
        S=2'b01; #10;
        S=2'b10; #10;
        S=2'b11; #10;

        // Test case 3
        A=4'b1100; B=4'b0011; C=4'b1110; D=4'b0001;
        S=2'b00; #10;
        S=2'b01; #10;
        S=2'b10; #10;
        S=2'b11; #10;

        // Test case 4
        A=4'b1010; B=4'b0101; C=4'b0110; D=4'b1001;
        S=2'b00; #10;
        S=2'b01; #10;
        S=2'b10; #10;
        S=2'b11; #10;

        $stop;
    end
endmodule

