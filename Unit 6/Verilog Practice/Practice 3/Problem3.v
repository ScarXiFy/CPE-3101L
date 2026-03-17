// Lauron, John Enrico D.
// Practice Problem 3

module Problem3 (
    input  door_sensor,    // D input from the door switch
    input  Clk,            // positive-edge triggered clock
    input  Reset,          // asynchronous active-high reset
    output reg access_flag // stored output (Q)
);

always @(posedge Clk or posedge Reset) begin
    if (Reset) begin
        access_flag <= 1'b0;          // clear event record
    end
    else begin
        access_flag <= door_sensor;   // store door status
    end
end

endmodule
