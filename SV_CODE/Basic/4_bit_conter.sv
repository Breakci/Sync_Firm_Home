`timescale 1ns / 1ps

module FourBitCounter #(parameter N = 4)(
    input logic clk,
    input logic n_rst,
    output logic [N-1:0]q
);

always_ff @(posedge clk or negedge n_rst) begin//此为异步reset，
    if(!n_rst)
        q <= '0;
    else
        q <= q + 1;
    
end
endmodule