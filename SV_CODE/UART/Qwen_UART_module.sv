// UART Transmitter (8N1: 8 data, No parity, 1 stop)
// Uses clock enable (baud_tick) — NO generated clock!
`timescale 1ns / 1ps

module uart_tx #(
    parameter CLK_FREQ_HZ = 50_000_000,  // e.g., 50 MHz
    parameter BAUD_RATE   = 115200       // e.g., 115200 bps
)(
    input  logic        clk,
    input  logic        rst_n,
    input  logic        tx_start,        // pulse to start transmission
    input  logic [7:0]  data_in,         // data to send
    output logic        txd,             // UART TX pin (idle = high)
    output logic        tx_done          // pulse when done
);

// -------------------------------
// Baud Rate Generator (as enable)
// -------------------------------
localparam int CLK_PER_BIT = CLK_FREQ_HZ / BAUD_RATE;
localparam int CNT_WIDTH   = $clog2(CLK_PER_BIT);

logic [CNT_WIDTH-1:0] baud_counter;
logic                 baud_tick;

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        baud_counter <= '0;
        baud_tick    <= 1'b0;
    end else begin
        baud_tick <= 1'b0;
        if (baud_counter == CLK_PER_BIT - 1) begin
            baud_counter <= '0;
            baud_tick    <= 1'b1;
        end else begin
            baud_counter <= baud_counter + 1;
        end
    end
end

// -------------------------------
// UART TX State Machine
// -------------------------------
typedef enum logic [3:0] {
    IDLE      = 4'd0,
    START_BIT = 4'd1,
    DATA_BITS = 4'd2,
    STOP_BIT  = 4'd3,
    DONE      = 4'd4
} state_t;

state_t state, next_state;
logic [2:0]  bit_cnt;      // count 0～7 for data bits
logic [7:0]  shift_reg;

// State register
always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        state     <= IDLE;
        bit_cnt   <= '0;
        shift_reg <= '0;
        txd       <= 1'b1;  // idle high
        tx_done   <= 1'b0;
    end else if (baud_tick) begin  // ← only update on baud tick!
        state <= next_state;
        tx_done <= 1'b0;  // default

        unique case (state)
            IDLE: begin
                txd <= 1'b1;
                if (tx_start) begin
                    shift_reg <= data_in;
                    bit_cnt   <= 3'd0;
                    next_state <= START_BIT;
                end else begin
                    next_state <= IDLE;
                end
            end

            START_BIT: begin
                txd <= 1'b0;  // start bit = low
                next_state <= DATA_BITS;
            end

            DATA_BITS: begin
                txd <= shift_reg[0];
                if (bit_cnt == 7) begin
                    next_state <= STOP_BIT;
                end else begin
                    shift_reg <= {1'b0, shift_reg[7:1]}; // right shift
                    bit_cnt   <= bit_cnt + 1;
                    next_state <= DATA_BITS;
                end
            end

            STOP_BIT: begin
                txd <= 1'b1;  // stop bit = high
                next_state <= DONE;
            end

            DONE: begin
                txd <= 1'b1;
                tx_done <= 1'b1;  // pulse done
                next_state <= IDLE;
            end

            default: begin
                state <= IDLE;
                next_state <= IDLE;
            end
        endcase
    end
end

endmodule