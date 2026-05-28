set_property SRC_FILE_INFO {cfile:e:/JW_Projects/JW3119E_ADC_FETCHER/JW3119E_ADC_FETCHER.srcs/sources_1/ip/clk_ila/clk_ila.xdc rfile:../../../JW3119E_ADC_FETCHER.srcs/sources_1/ip/clk_ila/clk_ila.xdc id:1 order:EARLY scoped_inst:inst} [current_design]
current_instance inst
set_property src_info {type:SCOPED_XDC file:1 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in]] 0.2
