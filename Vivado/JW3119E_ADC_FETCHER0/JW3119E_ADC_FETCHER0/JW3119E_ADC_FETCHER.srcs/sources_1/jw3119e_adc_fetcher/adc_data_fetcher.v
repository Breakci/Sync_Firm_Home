// ****************************************************************************
// *
// *               Joulwatt Electronic Technology Co.,Ltd
// *                        www.joulwatt.com
// *
// ****************************************************************************
// *
// * This file is part of the Joulwatt Technology. Joulwatt is the
// * developer of the Original Code and owns the copyrights in the portions
// * it created.
// *
// * This file, and the files included with this file, is distributed and made
// * available on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
// * EXPRESS OR IMPLIED, AND REALNETWORKS HEREBY DISCLAIMS ALL SUCH WARRANTIES,
// * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY, FITNESS
// * FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
// *
// * Copyright (c) 2023 Joulwatt, Inc.
// * All Rights Reserved.
// *
// ****************************************************************************
// *
// *    File        : adc_data_fetcher.v
// *    Author      : LiZhiwei
// *    Date        : 2023å¹?11æœ?24æ—? æ˜ŸæœŸäº? 15æ—?14åˆ?39ç§?
// *    Description :
// *
// ****************************************************************************
// *    Version:0.1
// ****************************************************************************
                                                                               
`timescale 1ns/100ps
                                                                               
 module adc_data_fetcher (
           input          wire          i_sys_rst_n                ,
           input          wire          i_sys_clk                  ,

			  input          wire          i_en_fetch                 ,

			  input          wire          i_adc_debug_clk            ,
			  input          wire          i_adc_debug_valid          ,
			  input          wire          i_adc_debug_data           ,

			  output         reg           o_adc_data_valid           ,
			  output         reg  [13:0]   o_adc_data                  
 );
 wire adc_debug_clk_synced ;
 wire adc_debug_clk_pos    ;

 sync_dff inst_clk_sync(/*autoinst*/
         .i_sys_rst_n            (i_sys_rst_n                    ), //input
         .i_sys_clk              (i_sys_clk                      ), //input
         .i_signal_orig          (i_adc_debug_clk                ), //input
         .o_signal_sync          (adc_debug_clk_synced           )  //output
     );

 posedge_det #(
      .DET_LOW_DFF  (1) ,
      .DET_HIGH_DFF (1)
 )
 inst_adc_debug_clk_pos(
      .i_sys_rst_n             (i_sys_rst_n              ),
      .i_sys_clk               (i_sys_clk                ),
      .i_signal                (adc_debug_clk_synced     ),
      .o_posedge               (adc_debug_clk_pos        )
 ); 

 always@(posedge i_sys_clk or negedge i_sys_rst_n)
 begin
   if(~i_sys_rst_n)
	  o_adc_data_valid <= 1'b0 ;
	else if(~i_en_fetch)
	  o_adc_data_valid <= 1'b0 ;
	else if(adc_debug_clk_pos)
	  o_adc_data_valid <= ~i_adc_debug_valid ;
	else
	  o_adc_data_valid <= 1'b0;
 end
 
 always@(posedge i_sys_clk or negedge i_sys_rst_n)
 begin
   if(~i_sys_rst_n)
	  o_adc_data <= 14'd0 ;
	else if(~i_en_fetch)
	  o_adc_data <= 14'd0 ;
	else if(o_adc_data_valid)
	  o_adc_data <= 14'd0 ;
	else if(adc_debug_clk_pos&i_adc_debug_valid)
	  o_adc_data <= {i_adc_debug_data,o_adc_data[13:1]};
 end
          
 endmodule
                                                                               
