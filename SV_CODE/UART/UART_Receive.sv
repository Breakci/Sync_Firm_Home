///Receive module of UART

'timescale 1ns/1ps

module My_UART_RX #(
    parameter int BAUD_FREQ         = 9600,
    parameter int MESSAGE_LENGTH    = 8
) (
    input logic     UART_rx,
    input logic     clk_50m,
    input logic     rst_n,
    output logic    target_baud_tick,
    output logic [7:0]receive_message,
    output logic    receive_done
);
    localparam real CYCLES_PER_HALF_PERIOD_REAL = 50e6 / (BAUD_FREQ);
    localparam int  CYCLES_PER_HALF_PERIOD      = (CYCLES_PER_HALF_PERIOD_REAL > 1.0) 
                                                ? int'(CYCLES_PER_HALF_PERIOD_REAL)
                                                : 1;
    localparam int CNT_WIDTH                    = $clog2(CYCLES_PER_HALF_PERIOD);

    logic [CNT_WIDTH-1:0] baud_counter;

    always_ff @( posedge clk_50m or negedge rst_n) begin 
        if (!rst_n) begin
            baud_counter <=0 ;
            target_baud_tick <= 0;
        end else begin
            if (baud_counter == CYCLES_PER_HALF_PERIOD - 1)begin
                target_baud_tick <= 1;
                baud_counter <= 0 ;
            end else begin
                baud_counter <= baud_counter + 1;
                target_baud_tick <= 0;
            end
        end
    end

    typedef enum logic{
        IDLE,
        RECEIVE,
        DONE
    }UART_state;

    UART_state current_state, next_state;

    logic [2:0]which_bit;

    always_ff @(posedge clk_50m or negedge rst_n)begin
        if(!rst_n)begin
            current_state   <= IDLE;
            next_state      <= IDLE;
            which_bit       <= 0;
        end else if(target_baud_tick == 1)begin
            case(current_state)
                IDLE:begin
                    if(UART_rx == 0)begin
                        next_state <= RECEIVE;
                    end else begin
                        next_state <= IDLE;
                    end
                end
                RECEIVE: begin
                    if(which_bit != MESSAGE_LENGTH - 1)begin
                        receive_message[which_bit] <= UART_rx;
                        which_bit <= which_bit +1;
                        next_state <= RECEIVE;
                    end else begin 
                        which_bit <= 0;     
                        next_state <= DONE;
                    end                   
                end
                DONE:begin
                    if(UART_rx)begin
                        receive_done <= 1;
                        next_state <= IDLE;
                    end else begin
                        wrong;
                    end
                end
            endcase
            current_state <= next_state;
        end else begin
            //do nothing
        end
    end
endmodule