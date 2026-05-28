module top
(
        input          rst_n,
        input          ila_clk_in,

        input          UART_RX   ,
        output          UART_TX   ,
        
        input          adc_debug_clk,
        input          adc_debug_valid,
        input          adc_debug_data,

		  output         led_s,
		  output         sample_led,
		  output         write_led,
		  output         clear_led

);

wire  rst_n_synced    ;
wire  fetch_en_synced ;
wire  clk_20m         ;

reset_sync u_reset_sync(/*autoinst*/
        .i_sys_rst_n            (rst_n                          ), //input
        .i_sys_clk              (clk_20m                         ), //input
        .i_scan_mode            (1'b0                           ), //input
        .i_scan_rst_n           (1'b1                           ), //input
        .o_sys_rst_n            (rst_n_synced                   )  //output
    );
wire [7:0] data_in ;
wire [7:0] data_out;
wire       data_out_valid;
wire       data_out_ready;
wire       data_in_valid ;

fetcher_top u_fetcher_top(/*autoinst*/
        .sys_clk                (clk_20m                        ), //input // INST_NEW
        .rst_n                  (rst_n_synced                   ), //input
        .data_in                (data_in[7:0]                   ), //input // INST_NEW
        .data_in_valid          (data_in_valid                  ), //input // INST_NEW
        .data_out               (data_out[7:0]                  ), //output // INST_NEW
        .data_out_valid         (data_out_valid                 ), //output // INST_NEW
        .data_out_ready         (data_out_ready                 ), //input // INST_NEW
        .adc_debug_clk          (adc_debug_clk                  ), //input
        .adc_debug_valid        (adc_debug_valid                ), //input
        .adc_debug_data         (adc_debug_data                 ), //input
        .sample_led             (sample_led                     ), //output
        .write_led              (write_led                      ), //output
        .clear_led              (clear_led                      )  //output
    );


 uart_rx #(
        .CLK_FRE   (20),
		  .BAUD_RATE (115200)
 )
 u_uart_rx(/*autoinst*/
        .clk                    (clk_20m                        ), //input
        .rst_n                  (rst_n_synced                   ), //input
        .rx_data                (data_in[7:0]                   ), //output
        .rx_data_valid          (data_in_valid                  ), //output
        .rx_data_ready          (1'b1                           ), //input
        .rx_pin                 (UART_RX                        )  //input
    );

 uart_tx  #(
        .CLK_FRE   (20),
		.BAUD_RATE (115200)
 )
 u_uart_tx(/*autoinst*/
        .clk                    (clk_20m                        ), //input
        .rst_n                  (rst_n_synced                   ), //input
        .tx_data                (data_out[7:0]                  ), //input
        .tx_data_valid          (data_out_valid                 ), //input
        .tx_data_ready          (data_out_ready                 ), //output
        .tx_pin                 (UART_TX                        )  //output
    );






    
reg [31:0] led_1s;
assign led_s = led_1s > 32'd 19_999_999;
always@(posedge clk_20m or negedge rst_n_synced)
begin
  if(~rst_n_synced)
    led_1s <= 32'd0;
  else if(led_1s == 32'd39_999_999)
    led_1s <= 32'd0;
  else
    led_1s <= 32'd1 + led_1s;
end
//assign clk_20m = ila_clk_in;
 clk_ila u_clk_ila
   (
    // Clock out ports
    .clk_out(clk_20m),     // output clk_out
   // Clock in ports
    .clk_in(ila_clk_in));      // input clk_in

endmodule


