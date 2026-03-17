// common_modules.v
// Collection of small synthesizable modules for study / exam reference.
// Verilog-2001 style.

`timescale 1ns/1ps

// 1) 2-to-1 multiplexer (parameterized width)
module mux2 #(parameter W = 1) (
    input  wire [W-1:0] a,
    input  wire [W-1:0] b,
    input  wire         sel,
    output wire [W-1:0] y
);
    assign y = sel ? b : a;
endmodule

// 2) 4-to-1 multiplexer (parameterized)
module mux4 #(parameter W = 1) (
    input  wire [W-1:0] d0, d1, d2, d3,
    input  wire [1:0]   sel,
    output wire [W-1:0] y
);
    wire [W-1:0] tmp0 = sel == 2'b00 ? d0 :
                        sel == 2'b01 ? d1 :
                        sel == 2'b10 ? d2 : d3;
    assign y = tmp0;
endmodule

// 3) 2-to-4 decoder (with enable)
module decoder2to4 (
    input  wire [1:0] in,
    input  wire       en,
    output wire [3:0] out
);
    assign out = en ? (4'b0001 << in) : 4'b0000;
endmodule

// 4) 4-bit ripple-carry adder (combinational)
module ripple_adder4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);
    wire c1, c2, c3;
    // full adders implemented with assign (combinational)
    assign {c1, sum[0]} = a[0] + b[0] + cin;
    assign {c2, sum[1]} = a[1] + b[1] + c1;
    assign {c3, sum[2]} = a[2] + b[2] + c2;
    assign {cout, sum[3]} = a[3] + b[3] + c3;
endmodule

// 5) 4-bit magnitude comparator (a == b, a > b, a < b)
module comparator4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    output wire       eq,
    output wire       gt,
    output wire       lt
);
    assign eq = (a == b);
    assign gt = (a > b);
    assign lt = (a < b);
endmodule

// 6) D flip-flop with synchronous reset and enable (edge-triggered)
module dff_sync #(
    parameter W = 1
) (
    input  wire             clk,
    input  wire             rst_n, // active low synchronous reset
    input  wire             en,
    input  wire [W-1:0]     d,
    output reg  [W-1:0]     q
);
    always @(posedge clk) begin
        if (!rst_n)
            q <= {W{1'b0}};
        else if (en)
            q <= d;
    end
endmodule

// 7) 4-bit binary up-counter with enable and synchronous reset
module counter4 (
    input  wire clk,
    input  wire rst_n, // synchronous active-low reset
    input  wire en,
    output reg  [3:0] q
);
    always @(posedge clk) begin
        if (!rst_n)
            q <= 4'b0000;
        else if (en)
            q <= q + 1'b1;
    end
endmodule

// 8) 4-bit shift register (serial in, parallel out) - positive edge
module shift_reg4 (
    input  wire clk,
    input  wire rst_n,
    input  wire si,       // serial input
    output reg  [3:0] q
);
    always @(posedge clk) begin
        if (!rst_n)
            q <= 4'b0000;
        else
            q <= {q[2:0], si}; // shift left, new bit enters LSB
    end
endmodule
