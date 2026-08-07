module ram(
    input clk,
    input we,
    input [2:0] addr,
    input [7:0] data_in,
    output reg [7:0] data_out
);

reg [7:0] memory [0:7];

always @(posedge clk) begin
    if (we)
        memory[addr] <= data_in;

    data_out <= memory[addr];
end

endmodule