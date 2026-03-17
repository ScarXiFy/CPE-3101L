/*****************************
* File:				FullAdder.v
* Author:			John Enrico Desalago Lauron
* Class:				CPE 3101L
* Group/Schedule:	Group 1 Fri 7:30 - 10:30 AM
* Description: 	Verilog HDL Code of FullAdder
******************************/

module FullAdder (A, B, C_in, S, C_out);

		input		A, B, C_in;
		output	C_out, S;
		wire		W1S, W2C, W3O;
		
		HalfAdder HA1 (A, B, W2C, W1S);
		HalfAdder HA2 (W1S, C_in, W3O, S);
		or			 O1	(C_out, W3O, W2C);
		
endmodule
