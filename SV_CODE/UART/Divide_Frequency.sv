//specific clk generate
`timescale 1ns / 1ps
module clk_gen #(
    parameter real TARGET_FREQ_HZ = 9600
) (
    input logic clk_50m,
    input logic rst_n,
    output logic t_clk
);
    localparam real CYCLES_PER_HALF_PERIOD_REAL = 50e6 / (2.0 * TARGET_FREQ_HZ);
    localparam int  CYCLES_PER_HALF_PERIOD      = (CYCLES_PER_HALF_PERIOD_REAL > 1.0) 
                                                ? int'(CYCLES_PER_HALF_PERIOD_REAL)
                                                : 1;
    localparam int CNT_WIDTH = $clog2(CYCLES_PER_HALF_PERIOD + 1);

    logic [CNT_WIDTH-1:0] j;
    logic t_clk_reg;

    always_ff @( posedge clk_50m or negedge rst_n ) begin
        if(!rst_n)begin
            t_clk_reg <= 0;
            j <= '0;
        end
        else begin
            if(j < CYCLES_PER_HALF_PERIOD - 1)
                j <= j+1;
            else begin
                t_clk_reg <= ~t_clk_reg;
                j <= '0;
            end
        end
    end

    assign t_clk = t_clk_reg;

endmodule
