`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.12.2026 16:58:51
// Design Name: 
// Module Name: rom
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module rom #(
    parameter AW = 17, DW = 8, DEPTH = 100352,
    parameter FILE = "W1.mem"
)(
    input  wire          clk,
    input  wire [AW-1:0] addr,
    output reg  [DW-1:0] dout
);
    (* rom_style = "block" *) reg [DW-1:0] mem [0:DEPTH-1];
    initial $readmemh(FILE, mem);
    always @(posedge clk) dout <= mem[addr];
endmodule