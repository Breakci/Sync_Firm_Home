`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/27 16:37:28
// Design Name: 
// Module Name: 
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


module Encoder (
    output logic [1:0]q,
    output logic valid,
    input logic [3:0]d
    
    );
       
always_comb begin
    unique casez(d)
    4'b1???: q = 3;
    4'b01??: q = 2;
    4'b001?: q = 1;
    4'b0001: q = 0;
    4'b0000: begin
             q = 0;
             valid = 0;
             end
    endcase
end
endmodule
