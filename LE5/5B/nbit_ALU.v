/***********************************
* File:					hex7seg.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Verilog HDL Code of n-Bit Arithmetic and Logic Unit (ALU)
************************************/

module nbit_ALU #(parameter N = 4) (
    input  wire [N-1:0] A,
    input  wire [N-1:0] B,
    input  wire [2:0]   mode,
    output reg  [N-1:0] Y,
    output reg          carry_borrow
);

    reg [N:0] sum;

    always @(*) begin
        // defaults
        Y = {N{1'b0}};
        carry_borrow = 1'b0;
        sum = {N+1{1'b0}};

        case (mode)
            3'b000: begin // ADD
                sum = {1'b0, A} + {1'b0, B};
                Y = sum[N-1:0];
                carry_borrow = sum[N];
            end
            3'b001: begin // SUB
                sum = {1'b0, A} + {1'b0, ~B} + 1'b1;
                Y = sum[N-1:0];
                carry_borrow = ~sum[N];
            end
            3'b010: Y = A & B; // AND
            3'b011: Y = A | B; // OR
            3'b100: Y = A ^ B; // XOR
            3'b101: Y = ~A;    // NOT
            3'b110: begin // INC
                sum = {1'b0, A} + 1'b1;
                Y = sum[N-1:0];
                carry_borrow = sum[N]; 
            end
            3'b111: begin // DEC
                sum = {1'b0, A} - 1'b1;
                Y = sum[N-1:0];
                carry_borrow = ~sum[N]; 
            end
        endcase
    end
endmodule

