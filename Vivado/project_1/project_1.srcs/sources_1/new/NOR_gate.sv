`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/20 10:10:19
// Design Name: 
// Module Name: NOR_gate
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


module NOR_gate(
    wire a,
    wire b,
    wire nand_out,
    wire nor_out
    );
    assign nand_out = ~(a&b);
    assign nor_out = ~(a|b);
endmodule
