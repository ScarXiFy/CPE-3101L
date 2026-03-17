/***********************************
* File:					Dec_2x4.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Verilog HDL Code of a 2x4 Decoder
************************************/

// Structural Modeling of 2x4 Decoder
module Dec_2x4 (
	input [1:0]		A,
	input				E,
	output [3:0]	Y
);


	// Declare Signals
	wire [1:0]		w;
	
	// Implement with gate primitives
	not N1 (w[0], A[0]);
	not N2 (w[1], A[1]);
	
	and D0 (Y[0], w[0], w[1], E);
	and D1 (Y[1], w[0], A[1], E);
	and D2 (Y[2], A[0], w[1], E);
	and D3 (Y[3], A[0], A[1], E);
	
endmodule
