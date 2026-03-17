
module Comparator_4Bit(

	input  [3:0] A, B,
	output [2:0] R
	
);

	assign R[2] = (A > B) ? 1'b1 : 1'b0;
	assign R[1] = (A == B) ? 1'b1 : 1'b0;
	assign R[0] = (A < B) ? 1'b1 : 1'b0;

endmodule
