`timescale 1ns/1ps

module alu_tb;

reg [3:0] a, b;
reg [2:0] sel;
wire [3:0] result;

alu uut (.a(a), .b(b), .sel(sel), .result(result));

initial begin

    $dumpfile("wave.vcd");
    $dumpvars(0, alu_tb);

    a = 4'b0101; b = 4'b0011;

    sel = 3'b000; #10; // ADD
    sel = 3'b001; #10; // SUB
    sel = 3'b010; #10; // AND
    sel = 3'b011; #10; // OR
    sel = 3'b100; #10; // NOT

    $finish;
end

endmodule