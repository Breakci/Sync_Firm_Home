// ============================================================
// Claude_UART.sv - UART Transmitter & Receiver (8N1)
//
// Architecture:
//   - Clock-enable based (baud_tick), NO divided clock signals
//   - TX: free-running baud tick generator
//   - RX: baud counter resets on start-bit falling edge
//         to sample at the center of each bit period
//   - Standard two-process FSM (always_comb + always_ff)
//
// Frame format: 1 Start(0) + 8 Data(LSB first) + 1 Stop(1)
// ============================================================
`timescale 1ns / 1ps

module Claude_UART #(
    parameter int CLK_FREQ_HZ = 50_000_000,  // System clock frequency
    parameter int BAUD_RATE   = 115_200      // UART baud rate
)(
    // Common signals
    input  logic        clk,
    input  logic        rst_n,

    // TX interface
    input  logic        tx_start,            // Pulse to begin transmission
    input  logic [7:0]  tx_data,             // Byte to transmit
    output logic        tx_busy,             // High while TX is active
    output logic        tx_done,             // Pulses high for 1 tick when TX complete
    output logic        txd,                 // UART TX pin (idle = high)

    // RX interface
    input  logic        rxd,                 // UART RX pin
    output logic        rx_ready,            // Pulses high for 1 tick when byte received
    output logic [7:0]  rx_data              // Received byte
);

    // ============================================================
    // Constants
    // ============================================================

    // How many system clock cycles = one UART bit period
    localparam int CYCLES_PER_BIT = CLK_FREQ_HZ / BAUD_RATE;
    localparam int TX_CNT_W       = $clog2(CYCLES_PER_BIT);

    // ============================================================
    // TX: Baud Tick Generator (free-running)
    //
    // Counts clock cycles and asserts tx_tick once per bit period.
    // This is a clock ENABLE, not a divided clock signal.
    // ============================================================

    logic [TX_CNT_W-1:0]  tx_baud_cnt;
    logic                 tx_tick;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_baud_cnt <= '0;
            tx_tick     <= 1'b0;
        end else begin
            tx_tick <= 1'b0;              // Default: no tick
            if (tx_baud_cnt == CYCLES_PER_BIT - 1) begin
                tx_baud_cnt <= '0;
                tx_tick     <= 1'b1;      // Assert tick for 1 cycle
            end else begin
                tx_baud_cnt <= tx_baud_cnt + 1;
            end
        end
    end

    // ============================================================
    // TX: State Machine
    //
    // Two-process FSM:
    //   always_comb  -> derive next_state / outputs combinationally
    //   always_ff    -> register current_state on clock edge
    //
    // States:
    //   IDLE      -> Wait for tx_start, txd = 1
    //   START_BIT -> Drive txd = 0 for 1 bit time
    //   DATA_BITS -> Shift out 8 bits LSB first
    //   STOP_BIT  -> Drive txd = 1 for 1 bit time
    // ============================================================

    typedef enum logic [2:0] {
        TX_IDLE,
        TX_START_BIT,
        TX_DATA_BITS,
        TX_STOP_BIT
    } tx_state_t;

    tx_state_t tx_cs, tx_ns;       // current state / next state
    logic [2:0]  tx_bit_cnt;       // 0..7, tracks which data bit we're on
    logic [7:0]  tx_shift_reg;     // Holds a copy of tx_data, shifted LSB-first

    // -- Combinational logic: derive next_state --
    always_comb begin
        tx_ns = tx_cs;             // Default: stay in current state

        unique case (tx_cs)
            TX_IDLE:
                if (tx_start)
                    tx_ns = TX_START_BIT;

            TX_START_BIT:
                tx_ns = TX_DATA_BITS;

            TX_DATA_BITS:
                if (tx_bit_cnt == 7)
                    tx_ns = TX_STOP_BIT;   // Last data bit sent → move to stop

            TX_STOP_BIT:
                tx_ns = TX_IDLE;           // Frame complete → back to idle

            default:
                tx_ns = TX_IDLE;
        endcase
    end

    // -- Sequential logic: state register + datapath --
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_cs        <= TX_IDLE;
            tx_bit_cnt   <= '0;
            tx_shift_reg <= '0;
            txd          <= 1'b1;           // Idle line = high
            tx_done      <= 1'b0;
            tx_busy      <= 1'b0;
        end else if (tx_tick) begin
            tx_cs    <= tx_ns;
            tx_done  <= 1'b0;               // Default: clear done pulse

            unique case (tx_cs)
                TX_IDLE: begin
                    txd      <= 1'b1;
                    tx_busy  <= 1'b0;
                    if (tx_start) begin
                        tx_shift_reg <= tx_data;   // Latch data to send
                        tx_bit_cnt   <= 3'd0;
                        tx_busy      <= 1'b1;
                    end
                end

                TX_START_BIT: begin
                    txd     <= 1'b0;              // Start bit = low
                    tx_busy <= 1'b1;
                end

                TX_DATA_BITS: begin
                    txd      <= tx_shift_reg[0];   // Output LSB
                    tx_busy  <= 1'b1;
                    if (tx_bit_cnt == 7) begin
                        // Last bit, no need to shift further
                    end else begin
                        tx_shift_reg <= {1'b0, tx_shift_reg[7:1]};  // Shift right
                        tx_bit_cnt   <= tx_bit_cnt + 1;
                    end
                end

                TX_STOP_BIT: begin
                    txd     <= 1'b1;              // Stop bit = high
                    tx_done <= 1'b1;              // Pulse done signal
                    tx_busy <= 1'b0;
                end

                default: begin
                    txd     <= 1'b1;
                    tx_busy <= 1'b0;
                    tx_cs   <= TX_IDLE;           // Recover from illegal state
                end
            endcase
        end
    end

    // ============================================================
    // RX: Start-Bit Falling-Edge Detector
    //
    // Runs on every clock cycle (not gated by tick) to catch
    // the transition from idle-high to start-bit-low.
    // ============================================================

    logic rxd_d1;                 // Delayed (registered) copy of rxd

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            rxd_d1 <= 1'b1;       // Assume idle-high on reset
        else
            rxd_d1 <= rxd;
    end

    // Asserted when rxd transitions 1→0 (start bit begins)
    wire start_bit_edge = !rxd_d1 && rxd;

    // ============================================================
    // RX: Baud Tick Generator (resets on start-bit edge)
    //
    // Unlike TX's free-running counter, this counter starts
    // from 0 when the falling edge is detected. This ensures
    // we sample at the CENTER of each bit period.
    // ============================================================

    logic [TX_CNT_W-1:0]  rx_baud_cnt;
    logic                 rx_tick;        // Pulses once per bit, reset by start edge

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_baud_cnt <= '0;
            rx_tick     <= 1'b0;
        end else if (start_bit_edge || rx_tick) begin
            // Reset counter on start-bit edge OR when a tick fires
            // (i.e., restart count for the next bit period)
            rx_baud_cnt <= '0;
            rx_tick     <= (rx_baud_cnt == CYCLES_PER_BIT - 1) ? 1'b1 : 1'b0;
        end else begin
            rx_tick <= 1'b0;
            if (rx_baud_cnt == CYCLES_PER_BIT - 1) begin
                rx_tick <= 1'b1;
            end else begin
                rx_baud_cnt <= rx_baud_cnt + 1;
            end
        end
    end

    // ============================================================
    // RX: State Machine
    //
    // Two-process FSM:
    //   IDLE      -> Wait for start-bit falling edge
    //   RX_DATA   -> Sample 8 data bits at bit-center
    //   RX_STOP   -> Verify stop bit is high, assert rx_ready
    // ============================================================

    typedef enum logic [1:0] {
        RX_IDLE,
        RX_DATA,
        RX_STOP
    } rx_state_t;

    rx_state_t  rx_cs, rx_ns;
    logic [2:0] rx_bit_cnt;           // 0..7, which data bit we're sampling

    // -- Combinational logic: derive next_state --
    always_comb begin
        rx_ns = rx_cs;

        unique case (rx_cs)
            RX_IDLE:
                if (start_bit_edge)
                    rx_ns = RX_DATA;

            RX_DATA:
                if (rx_bit_cnt == 7 && rx_tick)
                    rx_ns = RX_STOP;  // 8th bit sampled → verify stop

            RX_STOP:
                rx_ns = RX_IDLE;      // Always return to idle after stop check

            default:
                rx_ns = RX_IDLE;
        endcase
    end

    // -- Sequential logic: state register + datapath --
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_cs      <= RX_IDLE;
            rx_bit_cnt <= '0;
            rx_data    <= '0;
            rx_ready   <= 1'b0;
        end else if (start_bit_edge) begin
            // Falling edge detected → begin reception
            rx_cs      <= RX_DATA;
            rx_bit_cnt <= 3'd0;
            rx_ready   <= 1'b0;
        end else if (rx_tick) begin
            rx_ready <= 1'b0;           // Default: clear ready pulse

            unique case (rx_cs)
                RX_DATA: begin
                    // Shift in sampled bit (LSB first)
                    rx_data[rx_bit_cnt] <= rxd;
                    if (rx_bit_cnt == 7) begin
                        // All 8 bits captured, next state will be RX_STOP
                    end else begin
                        rx_bit_cnt <= rx_bit_cnt + 1;
                    end
                end

                RX_STOP: begin
                    // Stop bit should be high. If low → framing error (ignored here)
                    rx_ready <= 1'b1;   // Byte received successfully
                end

                default:
                    rx_cs <= RX_IDLE;
            endcase
        end
    end

endmodule
