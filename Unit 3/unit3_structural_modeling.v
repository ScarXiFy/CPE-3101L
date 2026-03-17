//============================================================
// Unit 3: Structural Modeling of Combinational Circuits
//============================================================
// Shows structural modeling, hierarchy, and testbench practice.
//============================================================

`timescale 1ns/1ps

//------------------------------------------------------------
// 1) 2-to-1 Line Multiplexer (using gate primitives)
//------------------------------------------------------------
module mux2x1 (
    input  wire [1:0] I,   // data inputs I[1:0]
    input  wire       S,   // select line
    output wire       Y    // output
);
    wire nS, w1, w2;

    not (nS, S);            // invert select
    and (w1, I[0], nS);     // select I0 when S=0
    and (w2, I[1], S);      // select I1 when S=1
    or  (Y,  w1, w2);       // combine
endmodule

//------------------------------------------------------------
// 2) 4-to-1 Line Multiplexer (using three 2x1 MUX submodules)
//------------------------------------------------------------
module mux4x1 (
    input  wire [3:0] I,
    input  wire [1:0] S,
    output wire       Y
);
    wire w0, w1;

    // instantiate lower-level MUXes
    mux2x1 MUX0 (.I(I[1:0]), .S(S[0]), .Y(w0));
    mux2x1 MUX1 (.I(I[3:2]), .S(S[0]), .Y(w1));
    mux2x1 MUX2 (.I({w1, w0}), .S(S[1]), .Y(Y));
endmodule

//------------------------------------------------------------
// 3) 8-to-1 Line Multiplexer (demonstrates hierarchy reuse)
//------------------------------------------------------------
module mux8x1 (
    input  wire [7:0] I,
    input  wire [2:0] S,
    output wire       Y
);
    wire [1:0] w;

    mux4x1 M0 (.I(I[3:0]), .S(S[1:0]), .Y(w[0]));
    mux4x1 M1 (.I(I[7:4]), .S(S[1:0]), .Y(w[1]));
    mux2x1 M2 (.I(w), .S(S[2]), .Y(Y));
endmodule

//------------------------------------------------------------
// 4) Simple Testbench for mux4x1 (combinational)
//------------------------------------------------------------
module tb_mux4x1;
    reg  [3:0] I;
    reg  [1:0] S;
    wire Y;

    // Unit Under Test
    mux4x1 uut (.I(I), .S(S), .Y(Y));

    initial begin
        $display(" time |  I3 I2 I1 I0 | S1 S0 | Y ");
        $monitor("%4t |  %b  |  %b  | %b", $time, I, S, Y);

        I = 4'b1010;
        S = 2'b00; #5;
        S = 2'b01; #5;
        S = 2'b10; #5;
        S = 2'b11; #5;

        $stop;
    end
endmodule
