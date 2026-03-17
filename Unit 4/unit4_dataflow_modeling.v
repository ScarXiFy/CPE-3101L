//============================================================
// Unit 4: Dataflow Modeling of Combinational Circuits
//============================================================
// Covers assign statements, conditional operators, z/x synthesis,
// concatenation, replication, and parameterized design.
//============================================================
`timescale 1ns/1ps

//------------------------------------------------------------
// 1) Full Adder (Dataflow Modeling)
//------------------------------------------------------------
module full_adder_df (
    input  wire x, y, z,   // inputs
    output wire S, C       // outputs: sum and carry
);
    assign S = x ^ y ^ z;          // sum = XOR of all inputs
    assign C = (x & y) | (y & z) | (x & z); // carry = majority
endmodule

//------------------------------------------------------------
// 2) 2x1 Multiplexer using Conditional Operator
//------------------------------------------------------------
module mux2x1_df (
    input  wire [1:0] I,
    input  wire       S,
    output wire       Y
);
    assign Y = S ? I[1] : I[0]; // if S=1 choose I1, else I0
endmodule

//------------------------------------------------------------
// 3) Tri-State Buffer (Z synthesis)
//------------------------------------------------------------
module tristate_buf (
    input  wire a_in,
    input  wire oe,  // output enable
    output wire y
);
    assign y = oe ? a_in : 1'bz; // high-impedance when disabled
endmodule

//------------------------------------------------------------
// 4) 4-bit Binary Adder (Hard literal version)
//------------------------------------------------------------
module bin_adder_4bit_v1 (
    input  wire [3:0] A, B,
    input  wire       Cin,
    output wire [3:0] Sum,
    output wire       Cout
);
    assign {Cout, Sum} = A + B + Cin; // full 4-bit addition
endmodule

//------------------------------------------------------------
// 5) 4-bit Binary Adder using Localparam Constants
//------------------------------------------------------------
module bin_adder_4bit_v2 (
    input  wire [3:0] A, B,
    input  wire       Cin,
    output wire [3:0] Sum,
    output wire       Cout
);
    localparam WIDTH = 4;
    assign {Cout, Sum} = A + B + Cin;
endmodule

//------------------------------------------------------------
// 6) N-bit Parameterized Adder (scalable design)
//------------------------------------------------------------
module bin_adder_nbit #(
    parameter N = 4
)(
    input  wire [N-1:0] A, B,
    input  wire          Cin,
    output wire [N-1:0]  Sum,
    output wire          Cout
);
    assign {Cout, Sum} = A + B + Cin;
endmodule

//------------------------------------------------------------
// 7) Concatenation and Replication Examples
//------------------------------------------------------------
module concat_replicate_demo;
    wire a1 = 1'b1;
    wire [3:0] a4 = 4'b1010;
    wire [7:0] b8, c8, d8;
    assign b8 = {a4, a4};               // concat two 4-bit signals
    assign c8 = {a1, a1, a4, 2'b00};    // mix bits + literals
    assign d8 = {b8[3:0], c8[3:0]};     // join lower 4 bits of each

    // replication
    wire [7:0] pad = {4{2'b01}};        // repeat "01" 4 times
endmodule

//------------------------------------------------------------
// 8) Testbench Example (for 4-bit Binary Adder)
//------------------------------------------------------------
module tb_bin_adder;
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Sum;
    wire Cout;

    // UUT: Unit Under Test
    bin_adder_nbit #(.N(4)) uut (
        .A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout)
    );

    initial begin
        $display(" time | A | B | Cin | Sum | Cout ");
        $monitor("%4t | %b | %b |  %b  | %b |  %b",
                 $time, A, B, Cin, Sum, Cout);

        A=4'd3; B=4'd4; Cin=0; #5;
        A=4'd7; B=4'd9; Cin=0; #5;
        A=4'd15; B=4'd1; Cin=1; #5;
        $stop;
    end
endmodule
