//=====================================================
// Testbench for SecurityFF
//=====================================================

`timescale 1ns/1ps

module Problem3_tb;

    reg door_sensor;
    reg Clk;
    reg Reset;
    wire access_flag;

    // Instantiate DUT
    Problem3 UUT (
        .door_sensor(door_sensor),
        .Clk(Clk),
        .Reset(Reset),
        .access_flag(access_flag)
    );

    // Clock generation (10 ns period)
    initial begin
        Clk = 0;
        forever #5 Clk = ~Clk;
    end

    initial begin
        // Initial values
        door_sensor = 0;
        Reset = 1;

        // Release reset after some time
        #12 Reset = 0;

        // Door opens (pulse)
        #10 door_sensor = 1;
        #10 door_sensor = 0;

        // Door remains closed
        #20;

        // Another door pulse
        #10 door_sensor = 1;
        #10 door_sensor = 0;

        // Activate asynchronous reset
        #15 Reset = 1;
        #10 Reset = 0;

        // Door opens again after reset
        #10 door_sensor = 1;
        #10 door_sensor = 0;

        // End simulation
        #50 $stop;
    end

endmodule
