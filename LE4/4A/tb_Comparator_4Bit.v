
`timescale 1 ns / 1 ps
module tb_Comparator_4Bit();

		reg  [3:0] A, B;
		wire [2:0] R;
		
		Comparator_4Bit UUT (.A(A), .B(B), .R(R));
		
		initial begin
			$display ("Time\tA\tB\t  G E L");
			$monitor ("%0t\t%b\t%b\t| %b %b %b", $time, A, B, R[2], R[1], R[0]);
			
			A=4'b0000; B=4'b0000; #10;
			A=4'b0101; B=4'b0011; #10;
			A=4'b1010; B=4'b1111; #10;
			A=4'b1111; B=4'b0001; #10;
			A=4'b0110; B=4'b0110; #10;
			A=4'b1001; B=4'b0111; #10;
			A=4'b0001; B=4'b1000; #10;
			A=4'b1110; B=4'b1110; #10;
			A=4'b0010; B=4'b0011; #10;
			A=4'b0100; B=4'b0101; #10;
			
			$stop;
			
		end

endmodule
