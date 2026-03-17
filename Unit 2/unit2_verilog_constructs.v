//============================================================
// Unit 2: Basic Constructs in Verilog HDL
// Author: Enrico’s Study Guide
//============================================================
// Topics covered:
// - Module declarations
// - Data types (wire, reg)
// - Structural modeling (module instantiation)
// - Gate primitives
// - Testbench structure
// - Time delays & stimulus generation
//============================================================

`timescale 1ns/1ps // time unit = 1ns, precision = 1ps

//------------------------------------------------------------
// 1. Basic Module Example
//------------------------------------------------------------
module half_adder (
    input  wire a, b,
    output wire sum, carry
);
    assign sum   = a ^ b;  // XOR operation
    assign carry = a & b;  // AND operation
endmodule

//------------------------------------------------------------
// 2. Full Adder using Structural Modeling (instantiation)
//------------------------------------------------------------
module full_adder (
    input  wire a, b, cin,
    output wire sum, cout
);
    wire s1, c1, c2;

    // Instantiate smaller modules (Half Adders)
    half_adder HA1 (.a(a),   .b(b),   .sum(s1), .carry(c1));
    half_adder HA2 (.a(s1),  .b(cin), .sum(sum), .carry(c2));

    // Combine carry outputs
    assign cout = c1 | c2;
endmodule

//------------------------------------------------------------
// 3. Using Gate Primitives
//------------------------------------------------------------
module gates_demo (
    input  wire A, B,
    output wire Y1, Y2, Y3
);
    and  (Y1, A, B); // AND gate
    or   (Y2, A, B); // OR gate
    not  (Y3, A);    // NOT gate
endmodule

//------------------------------------------------------------
// 4. Example of Vectors and Buses
//------------------------------------------------------------
module bus_demo (
    input  wire [3:0] A, B,
    output wire [3:0] SUM
);
    assign SUM = A + B; // 4-bit adder using vectors
endmodule

//------------------------------------------------------------
// 5. Testbench Example (no ports)
//------------------------------------------------------------
module tb_full_adder;
    // Declare testbench signals
    reg a, b, cin;
    wire sum, cout;

    // Instantiate Unit Under Test (UUT)
    full_adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    // Stimulus generator
    initial begin
        $display("Time | a b cin | sum cout");
        $monitor("%4t | %b %b  %b  |  %b   %b", $time, a, b, cin, sum, cout);
        a=0; b=0; cin=0; #5;
        a=0; b=1; cin=0; #5;
        a=1; b=0; cin=0; #5;
        a=1; b=1; cin=0; #5;
        a=1; b=1; cin=1; #5;
        $stop; // end simulation
    end
endmodule
