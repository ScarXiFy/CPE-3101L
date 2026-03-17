/***********************************
* File:          tb_hex7seg.v
* Author:        John Enrico Desalago Lauron
* Class:         CPE 3101L
* Group/Sched:   Group 1 – Friday 7:30–10:30 AM
* Description:   Testbench for Hexadecimal digit to 7-segment decoder
************************************/
`timescale 1ns/1ps

module tb_hex7seg;

    reg  [3:0] hex;
    reg        dp;
    wire [6:0] seg;
    wire       dp_out;

    integer i;

    // Instantiate Unit-Under-Test
    hex7seg uut (
        .hex(hex),
        .dp(dp),
        .seg(seg),
        .dp_out(dp_out)
    );

    initial begin
        $display("==============================================================");
        $display(" Time   Hex   DP     Display     DP_out");
        $display("==============================================================\n");
        $display(" Test DP @ 0:");
        dp = 0;

        for (i = 0; i < 16; i = i + 1) begin
            hex = i;
            #10 $display(" %4dns   %h     %b     %07b        %b", 
                         $time, hex, dp, seg, dp_out);
        end

        $display("\n--------------------------------------------------------------\n");
        $display(" Test DP @ 1:");
        dp = 1;

        for (i = 0; i < 16; i = i + 1) begin
            hex = i;
            #10 $display(" %4dns   %h     %b     %07b        %b", 
                         $time, hex, dp, seg, dp_out);
        end

        $display("==============================================================");
        #10 $finish;

    end

endmodule
