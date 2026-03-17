/*****************************
* File:				tb_FullAdder.v
* Author:			John Enrico Desalago Lauron
* Class:				CPE 3101L
* Group/Schedule:	Group 1 Fri 7:30 - 10:30 AM
* Description: 	Testbench file for FullAdder.v
******************************/

`timescale 1 ns / 1 ps
module tb_FullAdder ();

	reg		A, B, C_in;
	wire		C_out, S;
	
	FullAdder UUT (A, B, C_in, S, C_out);
	
	initial
	begin
		A = 0; B = 0; C_in = 0; 	#10
		A = 0; B = 0; C_in = 1; 	#10
		A = 0; B = 1; C_in = 0; 	#10
		A = 0; B = 1; C_in = 1; 	#10
		A = 1; B = 0; C_in = 0; 	#10
		A = 1; B = 0; C_in = 1; 	#10
		A = 1; B = 1; C_in = 0; 	#10
		A = 1; B = 1; C_in = 1; 	#30
		
		$stop;
	end
	
endmodule
		