// Lauron, John Enrico D.
// Practice Problem 1

module Problem1 (
    input  D_in,       // external data input
    input  Clk,        // posedge clock
    input  Reset,      // asynchronous active-high reset
    output reg P_odd   // output from Q
);

always @(posedge Clk or posedge Reset) begin
    if (Reset) begin
        P_odd <= 1'b0;                 // asynchronous clear
    end
    else begin
        P_odd <= D_in ^ P_odd;         // XOR feedback into D input
    end
end

endmodule
