module ram (
    input clk,                 // clock signal
    input we,                  // write enable (1 = write, 0 = read)
    input [3:0] addr,          // address (16 locations)
    input [7:0] data_in,       // input data
    output reg [7:0] data_out  // output data
);

// memory array (16 locations, each 8-bit)
reg [7:0] memory [0:15];

always @(posedge clk) begin
    if (we) begin
        // WRITE operation
        memory[addr] <= data_in;
    end else begin
        // READ operation
        data_out <= memory[addr];
    end
end

endmodule