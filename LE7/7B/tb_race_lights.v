/***********************************
* File:					tb_race_lights.v
* Author:				John Enrico Desalago Lauron
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Testbench for a Race Lights Controller (Mealy FSM)
************************************/
`timescale 1ns/1ps
module tb_race_lights;

    reg clk;
    reg nRESET;
    reg START;
    wire RED, YELLOW, GREEN;

    // Instantiate DUT
    race_lights dut (
        .clk_n(clk),
        .nRESET_n(nRESET),
        .START(START),
        .RED(RED),
        .YELLOW(YELLOW),
        .GREEN(GREEN)
    );

    // Clock: use 10ns period (sim time). For "1Hz semantics", we'll treat 1 cycle = 1 second in comments.
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10 ns period
    end

    initial begin
        // init
        nRESET = 0; // assert async reset
        START = 0;
        #12;
        nRESET = 1; // release reset (now in S_RED)
        #20;

        // Wait a bit, then assert START
        START = 1;
        #10; // START high for one clock (sampled at negedge)
        START = 0;

        // Let the sequence run (RED extra 1, YELLOW 1, GREEN 3)
        #200;

        $display("Race-lights simulation complete.");
        $stop;
    end

    initial begin
        $display("time\tclk\tSTART\tnRESET\tRED YELLOW GREEN");
        $monitor("%0t\t%b\t%b\t%b\t%1b   %1b      %1b", $time, clk, START, nRESET, RED, YELLOW, GREEN);
    end

endmodule
