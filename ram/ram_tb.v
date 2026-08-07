`timescale 1ns/1ps

module ram_tb;

reg clk;
reg we;
reg [2:0] addr;
reg [7:0] data_in;
wire [7:0] data_out;

ram uut (
    .clk(clk),
    .we(we),
    .addr(addr),
    .data_in(data_in),
    .data_out(data_out)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test sequence
initial begin
    $dumpfile("ram.vcd");
    $dumpvars(0, ram_tb);

    $display("---------------------------------------------");
    $display("Time\tWE\tAddr\tData_In\tData_Out");
    $display("---------------------------------------------");

    // Write operations
    we = 1;

    addr = 3'b000; data_in = 8'h11; #10;
    $display("%0t\t%b\t%b\t%h\t%h",$time,we,addr,data_in,data_out);

    addr = 3'b001; data_in = 8'h22; #10;
    $display("%0t\t%b\t%b\t%h\t%h",$time,we,addr,data_in,data_out);

    addr = 3'b010; data_in = 8'h33; #10;
    $display("%0t\t%b\t%b\t%h\t%h",$time,we,addr,data_in,data_out);

    addr = 3'b011; data_in = 8'h44; #10;
    $display("%0t\t%b\t%b\t%h\t%h",$time,we,addr,data_in,data_out);

    // Read operations
    we = 0;

    addr = 3'b000; #10;
    $display("%0t\t%b\t%b\t--\t%h",$time,we,addr,data_out);

    addr = 3'b001; #10;
    $display("%0t\t%b\t%b\t--\t%h",$time,we,addr,data_out);

    addr = 3'b010; #10;
    $display("%0t\t%b\t%b\t--\t%h",$time,we,addr,data_out);

    addr = 3'b011; #10;
    $display("%0t\t%b\t%b\t--\t%h",$time,we,addr,data_out);

    $finish;
end

endmodule