/*****************************
* File:				HalfAdder.v
* Author:			John Enrico Desalago Lauron
* Class:				CPE 3101L
* Group/Schedule:	Group 1 Fri 7:30 - 10:30 AM
* Description: 	Verilog HDL Code of HalfAdder
******************************/
module HalfAdder (x, y, C, S);

	input		x, y;
	output	C, S;
	
	xor		X1 (S, x, y);
	and		A1 (C, x, y);
	
endmodule
