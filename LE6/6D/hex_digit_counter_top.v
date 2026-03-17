/***********************************
* File:                 hex_digit_counter_top.v
* Author:               John Enrico Desalago Lauron
* Class:                CPE 3101L
* Group/Schedule:       Group 1 Fri 7:30 - 10:30 AM
* Description:          Top-level Verilog HDL code connecting the
*                       Clock Divider, Up-Down Counter, and Hex7Seg Decoder
************************************/

module hex_digit_counter_top (
    input  wire clk_50MHz,    // 50 MHz FPGA clock input
    input  wire nReset,       // Active-low asynchronous reset
    input  wire Load,         // Parallel load enable
    input  wire Count_en,     // Count enable
    input  wire Up,           // 1 = Count up, 0 = Count down
    input  wire [3:0] D,      // Parallel load data
    input  wire dp,           // Decimal point input
    output wire [6:0] seg,    // 7-segment display outputs
    output wire dp_out        // Decimal point output
);

    // Internal signals
    wire clk_2Hz;
    wire [3:0] count;

    //==============================
    // Clock Divider Instance
    //==============================
    clock_divider clkdiv_inst (
        .clk(clk_50MHz),
        .nReset(nReset),
        .clk_out(clk_2Hz)
    );

    //==============================
    // Up/Down Counter Instance
    //==============================
    up_down_counter counter_inst (
        .clk(clk_2Hz),
        .nReset(nReset),
        .Load(Load),
        .Count_en(Count_en),
        .Up(Up),
        .D(D),
        .Q(count)
    );

    //==============================
    // Hex to 7-Segment Decoder
    //==============================
    hex7seg decoder_inst (
        .hex(count),
        .dp(dp),
        .seg(seg),
        .dp_out(dp_out)
    );

endmodule
