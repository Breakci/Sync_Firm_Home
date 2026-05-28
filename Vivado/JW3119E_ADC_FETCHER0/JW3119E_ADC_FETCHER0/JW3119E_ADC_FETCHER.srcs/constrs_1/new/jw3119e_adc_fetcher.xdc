set_property PACKAGE_PIN T20 [get_ports adc_debug_clk]
set_property PACKAGE_PIN V20 [get_ports adc_debug_data]
set_property PACKAGE_PIN Y21 [get_ports adc_debug_valid]

set_property IOSTANDARD LVCMOS33 [get_ports adc_debug_clk]
set_property IOSTANDARD LVCMOS33 [get_ports adc_debug_data]
set_property IOSTANDARD LVCMOS33 [get_ports adc_debug_valid]


set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

set_property IOSTANDARD LVCMOS33 [get_ports led_s]
set_property PACKAGE_PIN H16 [get_ports led_s]

set_property IOSTANDARD LVCMOS33 [get_ports ila_clk_in]
set_property PACKAGE_PIN P15 [get_ports ila_clk_in]

set_property IOSTANDARD LVCMOS33 [get_ports clear_led]
set_property IOSTANDARD LVCMOS33 [get_ports sample_led]
set_property IOSTANDARD LVCMOS33 [get_ports write_led]
set_property PACKAGE_PIN G16 [get_ports sample_led]
set_property PACKAGE_PIN K15 [get_ports write_led]
set_property PACKAGE_PIN J15 [get_ports clear_led]

set_property PACKAGE_PIN M15 [get_ports rst_n]

set_property IOSTANDARD LVCMOS33 [get_ports UART_RX]
set_property IOSTANDARD LVCMOS33 [get_ports UART_TX]
set_property PACKAGE_PIN D11 [get_ports UART_TX]

set_property PACKAGE_PIN B16 [get_ports UART_RX]

create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 8192 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list u_clk_ila/inst/clk_out]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 8 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {u_fetcher_top/data_out[0]} {u_fetcher_top/data_out[1]} {u_fetcher_top/data_out[2]} {u_fetcher_top/data_out[3]} {u_fetcher_top/data_out[4]} {u_fetcher_top/data_out[5]} {u_fetcher_top/data_out[6]} {u_fetcher_top/data_out[7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 8 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {u_fetcher_top/data_in[0]} {u_fetcher_top/data_in[1]} {u_fetcher_top/data_in[2]} {u_fetcher_top/data_in[3]} {u_fetcher_top/data_in[4]} {u_fetcher_top/data_in[5]} {u_fetcher_top/data_in[6]} {u_fetcher_top/data_in[7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 2 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {u_fetcher_top/state[0]} {u_fetcher_top/state[1]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 3 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {u_uart_rx/state[0]} {u_uart_rx/state[1]} {u_uart_rx/state[2]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 1 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list u_fetcher_top/adc_debug_clk]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 1 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list u_fetcher_top/adc_debug_data]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 1 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list u_fetcher_top/adc_debug_valid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe7]
set_property port_width 1 [get_debug_ports u_ila_0/probe7]
connect_debug_port u_ila_0/probe7 [get_nets [list u_fetcher_top/data_in_valid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe8]
set_property port_width 1 [get_debug_ports u_ila_0/probe8]
connect_debug_port u_ila_0/probe8 [get_nets [list u_fetcher_top/data_out_ready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe9]
set_property port_width 1 [get_debug_ports u_ila_0/probe9]
connect_debug_port u_ila_0/probe9 [get_nets [list u_fetcher_top/data_out_valid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe10]
set_property port_width 1 [get_debug_ports u_ila_0/probe10]
connect_debug_port u_ila_0/probe10 [get_nets [list u_uart_rx/rx_pin]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk_20m]
