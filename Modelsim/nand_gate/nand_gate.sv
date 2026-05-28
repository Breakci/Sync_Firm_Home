`timescale 1ns / 1ps

module nand_gate(
    input logic a,b,c,
    output logic d
    );
assign d = ~(a & b & c);

endmodule

