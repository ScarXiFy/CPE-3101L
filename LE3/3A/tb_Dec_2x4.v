/***********************************
* File:					tb_Dec_2x4.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Testbench file for Dec_2x4.v
************************************/

`timescale 1 ns / 1 ps
module tb_Dec_2x4 ();

	// Testbench Signals
		reg [1:0]	A;
		reg			E;
		wire [3:0]	Y;
		
	// Instantiate the UUT
		Dec_2x4 UUT(A, E, Y);
		
	// generate stimuli
		initial begin
		$display ("Starting simulation at 0%d ns...", $time);
		
		E = 1'b0;	A = 2'b00;	#10
						A = 2'b01;	#10
						A = 2'b10;	#10
						A = 2'b11;	#10
						
		E = 1'b1;	A = 2'b00;	#10
						A = 2'b01;	#10
						A = 2'b10;	#10
						A = 2'b11;	#10
		$display ("Finished simulation at %0dns.", $time);
		
		$stop;
		end
	
endmodule	
