/***********************************
* File:                 tb_hex_digit_counter_top.v
* Author:               John Enrico Desalago Lauron
* Class:                CPE 3101L
* Group/Schedule:       Group 1 Fri 7:30 - 10:30 AM
* Description:          Testbench for Hexadecimal Digit Counter Top Module
************************************/

`timescale 1ns/1ps
module tb_hex_digit_counter_top;

    reg clk;
    reg nReset;
    reg Load;
    reg Count_en;
    reg Up;
    reg [3:0] D;
    reg dp;
    wire [6:0] seg;
    wire dp_out;

    // For faster simulation, override COUNT_MAX using defparam
    // (instead of 25,000,000, use 10 for visible toggles)
    defparam uut.clkdiv_inst.COUNT_MAX = 25'd10;

    // Instantiate the top module
    hex_digit_counter_top uut (
        .clk_50MHz(clk),
        .nReset(nReset),
        .Load(Load),
        .Count_en(Count_en),
        .Up(Up),
        .D(D),
        .dp(dp),
        .seg(seg),
        .dp_out(dp_out)
    );

    // Clock generator (10ns period = 100 MHz)
    initial clk = 0;
    always #5 clk = ~clk;

    // Stimulus
    initial begin
        // Initial state
        nReset   = 0;
        Load     = 0;
        Count_en = 0;
        Up       = 1;
        D        = 4'hA;
        dp       = 0;

        // Hold reset low for a few cycles
        #30; nReset = 1;

        // Load initial value (A)
        #10; Load = 1;
        #10; Load = 0;

        // Enable counting up
        Count_en = 1; Up = 1;
        #200;

        // Change direction to down-counting
        Up = 0;
        #200;

        // Stop simulation
        $stop;
    end

endmodule
