//============================================================
// Unit 5: Behavioral Modeling of Combinational Circuits
//============================================================
`timescale 1ns/1ps

//------------------------------------------------------------
// 1) 2x1 Multiplexer using always block
//------------------------------------------------------------
module mux2x1_beh (
    input  wire [1:0] I,
    input  wire       S,
    output reg        Y
);
    always @(*) begin
        if (S)
            Y = I[1];
        else
            Y = I[0];
    end
endmodule

//------------------------------------------------------------
// 2) 4x1 Multiplexer using case statement
//------------------------------------------------------------
module mux4x1_beh (
    input  wire [3:0] I,
    input  wire [1:0] S,
    output reg        Y
);
    always @(*) begin
        case (S)
            2'b00: Y = I[0];
            2'b01: Y = I[1];
            2'b10: Y = I[2];
            2'b11: Y = I[3];
            default: Y = 1'b0; // avoid latch
        endcase
    end
endmodule

//------------------------------------------------------------
// 3) 1-bit Full Adder (behavioral)
//------------------------------------------------------------
module full_adder_beh (
    input  wire x, y, cin,
    output reg  sum, cout
);
    always @(*) begin
        sum  = x ^ y ^ cin;
        cout = (x & y) | (y & cin) | (x & cin);
    end
endmodule

//------------------------------------------------------------
// 4) 2-bit Comparator (demonstrates relational operators)
//------------------------------------------------------------
module comparator2 (
    input  wire [1:0] A, B,
    output reg  lt, eq, gt
);
    always @(*) begin
        if (A > B) begin
            gt = 1; lt = 0; eq = 0;
        end else if (A < B) begin
            gt = 0; lt = 1; eq = 0;
        end else begin
            gt = 0; lt = 0; eq = 1;
        end
    end
endmodule

//------------------------------------------------------------
// 5) Simple ALU (illustrates case and operator synthesis)
//------------------------------------------------------------
module simple_alu (
    input  wire [3:0] A, B,
    input  wire [1:0] sel,
    output reg  [3:0] Y
);
    always @(*) begin
        case (sel)
            2'b00: Y = A + B; // addition
            2'b01: Y = A - B; // subtraction
            2'b10: Y = A & B; // bitwise AND
            2'b11: Y = A | B; // bitwise OR
            default: Y = 4'b0000;
        endcase
    end
endmodule

//------------------------------------------------------------
// 6) Demonstration of Blocking vs Non-blocking Assignments
//------------------------------------------------------------
module blocking_demo;
    reg a, b, c;

    initial begin
        a = 0; b = 1;
        // Blocking
        a = b;
        b = 0;
        $display("Blocking: a=%b b=%b", a, b);
    end
endmodule

module nonblocking_demo;
    reg a, b;

    initial begin
        a = 0; b = 1;
        // Non-blocking (executed in parallel)
        a <= b;
        b <= 0;
        #1 $display("Non-blocking: a=%b b=%b", a, b);
    end
endmodule

//------------------------------------------------------------
// 7) Testbench for simple_alu
//------------------------------------------------------------
module tb_simple_alu;
    reg [3:0] A, B;
    reg [1:0] sel;
    wire [3:0] Y;

    simple_alu uut (.A(A), .B(B), .sel(sel), .Y(Y));

    initial begin
        $display("time | sel | A | B | Y");
        $monitor("%4t | %b | %b | %b | %b", $time, sel, A, B, Y);

        A=4'd5; B=4'd3;
        sel=2'b00; #5; // add
        sel=2'b01; #5; // subtract
        sel=2'b10; #5; // AND
        sel=2'b11; #5; // OR
        $stop;
    end
endmodule
