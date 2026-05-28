'timescale 1ns/1ps

module My_UART #(
    parameter BAUD_FREQ
) (
    input logic clk_50m,
    input logic rst_n,
    input logic send_message,
    input logic message[7:0],
    output logic target_baud_tick,
    output logic UART_tx,
    output logic send_over
);
    localparam real CYCLES_PER_HALF_PERIOD_REAL = 50e6 / (BAUD_FREQ);
    localparam int  CYCLES_PER_HALF_PERIOD      = (CYCLES_PER_HALF_PERIOD_REAL > 1.0) 
                                                ? int'(CYCLES_PER_HALF_PERIOD_REAL)
                                                : 1;
    localparam int CNT_WIDTH = $clog2(CYCLES_PER_HALF_PERIOD);

    logic [CNT_WIDTH-1:0] j;

    always_ff @( posedge clk_50m or negedge rst_n) begin 
        if (!rst_n) begin
            j <=0 ;
            target_baud_tick <= 0;
        end else begin
            if (j == CYCLES_PER_HALF_PERIOD - 1)begin
                target_baud_tick <= 1;
                j <=0 ;
            end else begin
                j<=j+1;
                target_baud_tick <= 0;
            end
        end
    end

    typedef enum logic{
        IDLE,
        START,
        DONE
    }UART_state;

    UART_state current_state, next_state;

    logic [2:0]which_bit;
    always_ff @(posedge clk_50m or negedge rst_n)begin
        if(!rst_n)begin
            current_state <= IDLE;
            which_bit     <= 0;
            send_over     <= 0;
            UART_tx       <= 1'b1;
        end else if(target_baud_tick == 1)begin
            case(current_state)
                IDLE:begin
                    which_bit <= 0;
                    send_over <= 0;
                    UART_tx <= 1;
                    if(send_message)begin
                        next_state <= START;
                    end else begin
                        next_state <= IDLE;
                    end
                end
                START: begin
                    UART_tx <= message[which_bit];
                    
                    if (which_bit == 7) begin
                        next_state <= DONE;
                    end else begin
                        which_bit <= which_bit + 1;
                        next_state <= START;
                    end    
                end
                DONE:begin
                    UART_tx <= 1;
                    send_over <= 1;
                    next_state <= IDLE;
                end
            endcase
            current_state <= next_state;
        end else begin
            //do nothing
        end
    end
endmodule