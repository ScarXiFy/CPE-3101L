//=====================================================
// Testbench for Problem1
//=====================================================

`timescale 1ns/1ps

module Problem1_tb;

    reg D_in;
    reg Clk;
    reg Reset;
    wire P_odd;

    // Instantiate DUT
    Problem1 UUT (
        .D_in(D_in),
        .Clk(Clk),
        .Reset(Reset),
        .P_odd(P_odd)
    );

    // Clock generation (10 ns period)
    initial begin
        Clk = 0;
        forever #5 Clk = ~Clk;
    end

    initial begin
        // Initial values
        D_in = 0;
        Reset = 1;

        // Apply reset
        #12 Reset = 0;

        // Apply input sequence to test parity accumulation
        #10 D_in = 1;
        #10 D_in = 0;
        #10 D_in = 1;
        #10 D_in = 1;
        #10 D_in = 0;
        #10 D_in = 1;

        // Activate reset midway to confirm asynchronous behavior
        #7  Reset = 1;
        #10 Reset = 0;

        // More stimulus
        #10 D_in = 1;
        #10 D_in = 0;

        // Finish simulation
        #50 $stop;
    end

endmodule
