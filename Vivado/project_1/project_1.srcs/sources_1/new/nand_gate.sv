`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/21 19:04:44
// Design Name: 
// Module Name: nand_gate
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


module nand_gate(
    input logic a,b,c,
    output logic d
    );
assign d = ~(a & b & c);
//用assign的话宣告wire，logic使用always_comb
//还可以调用与非门原语
//nand u_nand (d,a,b,c);

endmodule

