// tb_examples.v
`timescale 1ns/1ps
module tb_ripple_adder4;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;

    ripple_adder4 uut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $display("time a   b   cin | sum cout");
        a = 4'd0; b = 4'd0; cin = 0;
        #5 a = 4'd3; b = 4'd5; cin = 0;
        #5 a = 4'd9; b = 4'd7; cin = 1;
        #5 a = 4'd15; b = 4'd1; cin = 0;
        #5 $finish;
    end

    initial begin
        $monitor("%4t %2d %2d %b | %2d  %b", $time, a, b, cin, sum, cout);
    end
endmodule


module tb_counter4;
    reg clk = 0;
    reg rst_n;
    reg en;
    wire [3:0] q;
    counter4 uut (.clk(clk), .rst_n(rst_n), .en(en), .q(q));

    always #5 clk = ~clk; // 100MHz -> but timescale purely for simulation

    initial begin
        rst_n = 0; en = 0;
        #12 rst_n = 1; en = 1;
        #200 en = 0;
        #20 $finish;
    end

    initial begin
        $monitor("%0t | rst_n=%b en=%b q=%b", $time, rst_n, en, q);
    end
endmodule
