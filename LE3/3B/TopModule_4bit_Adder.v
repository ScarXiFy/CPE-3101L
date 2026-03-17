/***********************************
* File:					TopModule_4bit_Adder.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Verilog HDL Code of a 4-bit Adder using Full-Adder
************************************/
// Structural Modeling of 4-bit Ripple Carry Adder
module TopModule_4bit_Adder (
	input [3:0] 	A,
	input [3:0] 	B,
	input				C_in,
	output			C_out,
	output [3:0]	S
);
	// Declare Signals
		wire [2:0] w;

	// Instantiate First Full Adder (LSB)
		FullAdder F1(
			.A 		(A[0]),
			.B 		(B[0]),
			.C_in		(C_in),
			.C_out	(w[0]),
			.S			(S[0])
		);

	// Instantiate Second Full Adder
		FullAdder F2(
			.A 		(A[1]),
			.B 		(B[1]),
			.C_in		(w[0]),
			.C_out	(w[1]),
			.S			(S[1])
		);
	// Instantiate Third Full Adder
		FullAdder F3(
			.A 		(A[2]),
			.B 		(B[2]),
			.C_in		(w[1]),
			.C_out	(w[2]),
			.S			(S[2])
		);
		
	// Instantiate Fourth Full Adder (MSB)
		FullAdder F4(
			.A 		(A[3]),
			.B 		(B[3]),
			.C_in		(w[2]),
			.C_out	(C_out),
			.S			(S[3])
		);
		
endmodule
