`timescale 1ns/1ps
module tb_JK_FF;

reg clk, reset, J, K;
wire Q;

// Instantiate
JK_FF uut (.clk(clk), .reset(reset), .J(J), .K(K), .Q(Q));

initial begin
    clk = 0; forever #5 clk = ~clk;  // 10 ns period
end

initial begin
    $monitor("Time=%0t | Reset=%b | J=%b | K=%b | Q=%b", $time, reset, J, K, Q);
    reset = 1; J = 0; K = 0;
    #20; reset = 0;

    // Test various J-K combinations
    #10; J = 0; K = 0;
    #10; J = 0; K = 1;
    #10; J = 1; K = 0;
    #10; J = 1; K = 1;
    #10; J = 0; K = 1;
    #20; $stop;
end

endmodule
