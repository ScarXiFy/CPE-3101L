/************************************
* File:				tb_mux4x1_4bit.v
* Author:			John Enrico Desalago Lauron
* Class:				CPE3101L
* Group/Schedule:	Group 1 Fri 7:30 - 10:30 AM
* Description:		Testbench file for mux4x1.v (8-bit 4x1 Multiplexer)
*
************************************/

`timescale 1ns/1ps
module tb_mux4x1_8bit;

    reg  [7:0] A, B, C, D;
    reg  [1:0] S;
    wire [7:0] Y;

    // Instantiate with N=8
    mux4x1 #(8) uut (.A(A), .B(B), .C(C), .D(D), .S(S), .Y(Y));

    initial begin
        $display("Time\tS\tA\t\tB\t\tC\t\tD\t\t| Y");
        $monitor("%0t\t%b\t%b\t%b\t%b\t%b\t| %b", 
                  $time, S, A, B, C, D, Y);

        // -------- Test Case 1 --------
        A=8'b00000001; B=8'b00000010; C=8'b00000100; D=8'b00001000;
        S=2'b00; #10; // Expect Y=A
        S=2'b01; #10; // Expect Y=B
        S=2'b10; #10; // Expect Y=C
        S=2'b11; #10; // Expect Y=D

        // -------- Test Case 2 --------
        A=8'b11111111; B=8'b00000000; C=8'b10101010; D=8'b01010101;
        S=2'b00; #10;
        S=2'b01; #10;
        S=2'b10; #10;
        S=2'b11; #10;

        // -------- Test Case 3 --------
        A=8'b11001100; B=8'b00110011; C=8'b11110000; D=8'b00001111;
        S=2'b00; #10;
        S=2'b01; #10;
        S=2'b10; #10;
        S=2'b11; #10;

        // -------- Test Case 4 --------
        A=8'b10000001; B=8'b01111110; C=8'b01011010; D=8'b10100101;
        S=2'b00; #10;
        S=2'b01; #10;
        S=2'b10; #10;
        S=2'b11; #10;

        $stop;
    end
endmodule
