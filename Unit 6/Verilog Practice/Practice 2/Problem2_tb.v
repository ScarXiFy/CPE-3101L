//=====================================================
// Testbench for Problem2
//=====================================================

`timescale 1ns/1ps

module Problem2_tb;

    reg        Clk;
    reg        Reset;
    reg  [2:0] A;
    reg  [5:0] D;
    reg        RSI;
    reg        LSI;
    wire [5:0] Q;

    // Instantiate DUT
    Problem2 UUT (
        .Clk(Clk),
        .Reset(Reset),
        .A(A),
        .D(D),
        .RSI(RSI),
        .LSI(LSI),
        .Q(Q)
    );

    // Clock Generation (10ns period)
    initial begin
        Clk = 0;
        forever #5 Clk = ~Clk;
    end

    initial begin
        // Initialize inputs
        A = 3'b000;
        D = 6'b000000;
        RSI = 0;
        LSI = 0;

        // Apply asynchronous reset
        Reset = 1;
        #12;
        Reset = 0;

        //-----------------------------
        // Test: Hold (000)
        //-----------------------------
        A = 3'b000;
        #20;

        //-----------------------------
        // Test: Shift Left (001)
        //-----------------------------
        A = 3'b001;
        LSI = 1;
        #20;
        LSI = 0;
        #20;

        //-----------------------------
        // Test: Shift Right (010)
        //-----------------------------
        A = 3'b010;
        RSI = 1;
        #20;
        RSI = 0;
        #20;

        //-----------------------------
        // Test: Synchronous Clear (011)
        //-----------------------------
        A = 3'b011;
        #20;

        //-----------------------------
        // Test: Synchronous Preset (100)
        //-----------------------------
        A = 3'b100;
        #20;

        //-----------------------------
        // Test: Count Up (101)
        //-----------------------------
        A = 3'b101;
        #40;

        //-----------------------------
        // Test: Count Down (110)
        //-----------------------------
        A = 3'b110;
        #40;

        //-----------------------------
        // Test: Load (111)
        //-----------------------------
        A = 3'b111;
        D = 6'b101010;
        #20;

        // End simulation
        #50;
        $stop;
    end

endmodule
