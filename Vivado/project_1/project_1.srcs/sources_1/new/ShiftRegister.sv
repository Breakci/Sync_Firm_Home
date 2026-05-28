`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/27 16:48:16
// Design Name: 
// Module Name: ShiftRegister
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


module ShiftRegister #(parameter N=8)(
    input logic [1:0]s,
    output logic [N-1:0]q,
    input logic [N-1:0]d,
    input logic lin,rin,
    input logic clk,
    input logic n_rst
    );
       
always_ff @(posedge clk or negedge n_rst)begin
    if (!n_rst)
        q <= '0;
    else begin
        case(s)
            2'b00: q<=q;//00 hold
            2'b01: q <= { rin, q[N-2:0] };//ÓÒÒÆ
            2'b10: q <= { q[N-2:0], lin };//×óÒÆ
            2'b11:q<=d;//q=d
        endcase
    end
end

endmodule
