`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/27 16:37:28
// Design Name: 
// Module Name: dff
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


module dff #(parameter N=8)(
    output logic [N-1:0]q,
    input logic [N-1:0]d,
    input logic clk,
    input logic n_rst
    );
       
always_ff @(posedge clk or negedge n_rst)begin
    if (!n_rst)
        q <= '0;
    else
        q <= d;
end


endmodule
