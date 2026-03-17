`timescale 1ns/1ps
module tb_up_down_counter;

reg clk, nReset, Load, Count_en, Up;
reg [3:0] D;
wire [3:0] Q;

// Instantiate
up_down_counter uut (.clk(clk), .nReset(nReset), .Load(Load), .Count_en(Count_en), .Up(Up), .D(D), .Q(Q));

initial begin
    clk = 0; forever #5 clk = ~clk; // Clock 10ns period
end

initial begin
    $monitor("Time=%0t | nReset=%b | Load=%b | Count_en=%b | Up=%b | D=%b | Q=%b", 
              $time, nReset, Load, Count_en, Up, D, Q);

    nReset = 0; Load = 0; Count_en = 0; Up = 1; D = 4'b1010;
    #10; nReset = 1;

    // Load value
    #10; Load = 1; #10; Load = 0;

    // Count up
    Count_en = 1; Up = 1;
    #50;

    // Count down
    Up = 0;
    #50;

    // Disable count
    Count_en = 0;
    #20;

    // Reset
    nReset = 0; #10; nReset = 1;

    $stop;
end

endmodule
