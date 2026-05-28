
module fetcher_top
(
           input               sys_clk         , 
           input               rst_n           , 

  (* MARK_DEBUG="true" *)          input [7:0]         data_in         ,
  (* MARK_DEBUG="true" *)			  input               data_in_valid   ,

  (* MARK_DEBUG="true" *)         output[7:0]         data_out        ,
  (* MARK_DEBUG="true" *)         output              data_out_valid  ,
  (* MARK_DEBUG="true" *)		  input               data_out_ready  ,

  (* MARK_DEBUG="true" *)         input               adc_debug_clk   , 
  (* MARK_DEBUG="true" *)         input               adc_debug_valid , 
  (* MARK_DEBUG="true" *)         input               adc_debug_data  , 
           
           output              sample_led      ,
           output              write_led       ,
           output              clear_led        

);

/*FSM*/
(* MARK_DEBUG="true" *)reg [1:0] state       ;
reg [1:0] next_state  ;

reg [31:0]fetch_timer ;

//wire      sample_finish = fetch_timer == 32'd29_999_999 ;
wire      sample_finish = fetch_timer == 32'd9_999_999 ;
wire      sfifo_empty        ;

parameter [1:0] IDLE  = 2'b00,
					 SAMPLE= 2'b10,
					 WRITE = 2'b11;

assign sample_led = state != SAMPLE;
assign write_led  = state != WRITE ;
assign clear_led  = ~sfifo_empty    ;

always@(posedge sys_clk or negedge rst_n)
begin
  if(~rst_n)
	 state <= IDLE ;
  else
    state <= next_state ;
end

always@(*)
begin
  case(state)
    IDLE:begin
	 if(data_in_valid) begin
		if(data_in == 8'h00)
				next_state = SAMPLE ;
		else if(data_in == 8'h01)
				next_state = WRITE  ;
		else
				next_state = IDLE   ;
	 end
	 else         
		next_state = IDLE ;
	 end
	 SAMPLE:begin
	 if(sample_finish) next_state = IDLE  ;
	 else              next_state = SAMPLE ;
	 end
	 WRITE:begin
    if(sfifo_empty)  next_state = IDLE ;
	 else             next_state = WRITE;
	 end
	 default:next_state = IDLE ;
  endcase
end

wire       sfifo_w            ;
wire       sfifo_r            ;
wire [7:0] sfifo_in           ;
wire       sfifo_rst          ;

wire [13:0] adc_data          ;
reg  [13:0] adc_data_dff      ;
wire    adc_data_valid        ;
reg     adc_data_valid_dff1   ;
reg     adc_data_valid_dff2   ;
reg     sfifo_clear           ;

assign  sfifo_w = adc_data_valid_dff1 | adc_data_valid_dff2 ;
assign  sfifo_in= adc_data_valid_dff1 ? {2'd0,adc_data_dff[13:8]} : adc_data_dff[7:0] ;
assign  sfifo_rst = rst_n & sfifo_clear ;
assign  sfifo_r   = ((state == WRITE) && data_out_ready && (~sfifo_empty) )? 1'b1 : 1'b0 ;
assign  data_out_valid = sfifo_r ;

always@(posedge sys_clk or negedge rst_n)
begin
  if(~rst_n)
     sfifo_clear <= 1'b1 ;
  else if((data_in==8'h02) && data_in_valid)
     sfifo_clear <= 1'b0 ;
  else
     sfifo_clear <= 1'b1 ;
end

always@(posedge sys_clk or negedge rst_n)
begin
  if(~rst_n)
     fetch_timer <= 32'd0 ;
  else if(state==SAMPLE)
     fetch_timer <= 32'd1+fetch_timer ;
  else
     fetch_timer <= 32'd0 ;
end

fifo_generator_0 u_sfifo (
  .clk   ( sys_clk           ) , // input wire clk
  .srst  ( ~sfifo_rst         ) , // input wire srst
  .din   ( sfifo_in          ) , // input wire [7 : 0] din
  .wr_en ( sfifo_w           ) , // input wire wr_en
  .rd_en ( sfifo_r           ) , // input wire rd_en
  .dout  ( data_out          ) , // output wire [7 : 0] dout
  .full  (                   ) , // output wire full
  .empty ( sfifo_empty       ) ,  // output wire empty
  .data_count(               )    // output wire [17 : 0] data_count
);

//sfifo_qc #(
//        .width (8),
//        .depth (1024),
//        .ptr_width(10),
//        .RDATA_MODE(0)
//)
//u_sfifo(/*autoinst*/
//        .i_sys_clk                (sys_clk     ) , //input
//        .i_rst_n                  (rst_n&sfifo_clear) , //input
//        .i_sfifo_data             (sfifo_in    ) , //input
//        .i_sfifo_r                (sfifo_r     ) , //input
//        .i_sfifo_w                (sfifo_w     ) , //input
//        .i_sfifo_half_full_set    (0           ) , //input
//        .i_sfifo_flush            (0           ) , //input
//        .o_sfifo_data             (data_out    ) , //output
//        .o_sfifo_full             (            ) , //output
//        .o_sfifo_half_full        (            ) , //output
//        .o_sfifo_empty            (sfifo_empty ) , //output
//        .o_sfifo_overflow         (            ) , //output
//        .o_sfifo_underflow        (            ) , //output
//        .o_sfifo_ptr              (            ) //output
//    );


wire fetch_en = state==SAMPLE ;

adc_data_fetcher u_fetcher(/*autoinst*/
        .i_sys_rst_n            (rst_n                          ), //input
        .i_sys_clk              (sys_clk                        ), //input
        .i_en_fetch             (fetch_en                       ), //input
        .i_adc_debug_clk        (adc_debug_clk                  ), //input
        .i_adc_debug_valid      (adc_debug_valid                ), //input
        .i_adc_debug_data       (adc_debug_data                 ), //input
        .o_adc_data_valid       (adc_data_valid                 ), //output
        .o_adc_data             (adc_data[13:0]                 )  //output
    );

always@(posedge sys_clk or negedge rst_n)
begin
  if(~rst_n)
     adc_data_dff <= 14'd0 ;
  else if(adc_data_valid)
     adc_data_dff <= adc_data ;
end

always@(posedge sys_clk or negedge rst_n)
begin
  if(~rst_n)
     adc_data_valid_dff1 <= 1'd0 ;
  else
     adc_data_valid_dff1 <= adc_data_valid ;
end

always@(posedge sys_clk or negedge rst_n)
begin
  if(~rst_n)
     adc_data_valid_dff2 <= 1'd0 ;
  else
     adc_data_valid_dff2 <= adc_data_valid_dff1 ;
end

endmodule

