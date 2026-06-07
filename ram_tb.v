`timescale 1ns/1ps

module ram_tb;

reg clk;
reg we;
reg [3:0] addr;
reg [7:0] data_in;
wire [7:0] data_out;

// instantiate RAM
ram uut (
    .clk(clk),
    .we(we),
    .addr(addr),
    .data_in(data_in),
    .data_out(data_out)
);

// clock generation
always #5 clk = ~clk;

initial begin
    $dumpfile("ram_wave.vcd");
    $dumpvars(0, ram_tb);

    // initialize
    clk = 0;
    we = 0;
    addr = 0;
    data_in = 0;

    // WRITE data
    #10 we = 1; addr = 4'b0001; data_in = 8'b10101010;
    #10 we = 1; addr = 4'b0010; data_in = 8'b11110000;

    // READ data
    #10 we = 0; addr = 4'b0001;
    #10 we = 0; addr = 4'b0010;

    #20 $finish;
end

endmodule