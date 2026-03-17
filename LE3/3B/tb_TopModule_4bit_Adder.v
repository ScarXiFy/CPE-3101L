/***********************************
* File:            tb_TopModule_4bit_Adder.v
* Author:          John Enrico Desalago Lauron
* Class:           CPE 3101L
* Group/Schedule:  Group 1 Fri 7:30 - 10:30 AM
* Description:     Testbench for TopModule_4bit_Adder.v
************************************/

`timescale 1 ns / 1 ps

// Testbench Module
module tb_TopModule_4bit_Adder;

    // Declare Testbench Signals
    reg  [3:0] A;       
    reg  [3:0] B;       
    reg        C_in;    
    wire [3:0] S;       
    wire       C_out;   

    // Instantiate the UUT
    TopModule_4bit_Adder UUT (
        .A     (A),
        .B     (B),
        .C_in  (C_in),
        .S     (S),
        .C_out (C_out)
    );

    // generate stimuli
    initial begin
        // Display header in simulation log
        $display("Time\tA\tB\tC_in\t|\tS\tC_out");
        $display("-------------------------------------------------");

        // Apply another 8 input combinations
				A = 4'b0100; B = 4'b0010; C_in = 0; #10;
				A = 4'b0110; B = 4'b0011; C_in = 1; #10;
				A = 4'b1001; B = 4'b0100; C_in = 0; #10;
				A = 4'b0111; B = 4'b1000; C_in = 1; #10;
				A = 4'b1011; B = 4'b0110; C_in = 0; #10;
				A = 4'b1100; B = 4'b1100; C_in = 1; #10;
				A = 4'b1000; B = 4'b1000; C_in = 0; #10;
				A = 4'b0110; B = 4'b0110; C_in = 1; #10;

        // End simulation
        $stop;
    end
	 
    // Monitor signal changes
    initial begin
        $monitor("%0dns\t%b\t%b\t%b\t|\t%b\t%b",
                 $time, A, B, C_in, S, C_out);
    end

endmodule
