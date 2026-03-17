// Lauron, John Enrico D.
// Practice Problem for Unit 6
module Problem2 (
    input        Clk,       // positive-edge clock
    input        Reset,     // asynchronous active-high reset
    input  [2:0] A,         // control input
    input  [5:0] D,         // parallel load input
    input        RSI,       // right shift input
    input        LSI,       // left shift input
    output reg [5:0] Q      // register output
);

always @(posedge Clk or posedge Reset) begin
    if (Reset) begin
        Q <= 6'b000000;   // asynchronous clear
    end
    else begin
        case (A)
            3'b000: Q <= Q;                          // Hold

            3'b001: Q <= {Q[4:0], LSI};              // Shift Left

            3'b010: Q <= {RSI, Q[5:1]};              // Shift Right

            3'b011: Q <= 6'b000000;                  // Synchronous Clear

            3'b100: Q <= 6'b111111;                  // Synchronous Preset

            3'b101: Q <= Q + 1;                      // Count Up

            3'b110: Q <= Q - 1;                      // Count Down

            3'b111: Q <= D;                          // Parallel Load

            default: Q <= Q;                         // Safety
        endcase
    end
end

endmodule
