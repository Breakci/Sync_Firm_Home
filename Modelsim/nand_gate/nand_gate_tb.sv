//nand_gate_tb
`timescale 1ns / 1ps
module nand_gate_tb;

logic a,b,c;
logic d;

nand_gate u_and(
    .a(a),
    .b(b),
    .c(c),
    .d(d)
);

initial begin
    #10; a = 1'b0; b = 1'b0; c = 1'b0;
    #10; a = 1'b0; b = 1'b0; c = 1'b1;
    #10; a = 1'b0; b = 1'b1; c = 1'b0;
    #10; a = 1'b1; b = 1'b0; c = 1'b0;
    #10; a = 1'b1; b = 1'b1; c = 1'b1;
    $finish;
end

endmodule