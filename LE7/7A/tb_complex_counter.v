/***********************************
* File:					tb_nbit_ALU.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Testbench for a Complex 3-bit Counter (Moore FSM)
************************************/
`timescale 1ns/1ps
module tb_complex_counter;

    reg clk;
    reg nRESET;    // synchronous active low
    reg M;
    wire [2:0] COUNT;

    // Instantiate DUT (connect clk to clk signal; use inverted sense in module name as needed)
    complex_counter dut (
        .clk_n(clk),
        .nRESET(nRESET),
        .M(M),
        .COUNT(COUNT)
    );

    // Clock: we'll generate a 10ns period clock (neg-edge used by DUT)
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10 ns period
    end

    initial begin
        // Initialize
        M = 0;
        nRESET = 1;
        #1; // let simulator settle

        // Apply synchronous reset at next negative edge by driving nRESET low briefly
        // because reset is synchronous it should be asserted around clock edge
        nRESET = 0;
        #12; // hold low long enough to be sampled on a negedge (one cycle)
        nRESET = 1;

        // Let it count in binary for 8 cycles
        #80;

        // Switch to Gray in the middle
        M = 1;
        #80;

        // Switch back to binary
        M = 0;
        #80;

        // End simulation
        $display("Simulation finished.");
        $stop;
    end

    // optional monitor
    initial begin
        $display("time\tclk\tM\tnRESET\tCOUNT");
        $monitor("%0t\t%b\t%b\t%b\t%03b", $time, clk, M, nRESET, COUNT);
    end

endmodule