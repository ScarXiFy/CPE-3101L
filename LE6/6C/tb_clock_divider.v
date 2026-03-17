`timescale 1ns/1ps
module tb_clock_divider;

reg clk, nReset;
wire clk_out;

// Instantiate DUT
clock_divider uut (.clk(clk), .nReset(nReset), .clk_out(clk_out));

// 10ns clock (100 MHz for simulation)
initial clk = 0;
always #5 clk = ~clk;

initial begin
    nReset = 0;
    #20 nReset = 1;

    // Run for a while to observe toggles
    #500 $stop;
end

endmodule
