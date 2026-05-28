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
// *    File        : sync_dff.v
// *    Author      : LiZhiwei
// *    Date        : 2023年05月24日 星期三 13时29分39秒
// *    Description :
// *
// ****************************************************************************
// *    Version:0.1
// ****************************************************************************
                                                                               
`timescale 1ns/100ps
                                                                               
 module sync_dff #(
           parameter SYNC_LEVEL = 2 ,
           parameter SYNC_WIDTH = 1
 )
 (
           input          wire                       i_sys_rst_n          ,
           input          wire                       i_sys_clk            ,

           input          wire [SYNC_WIDTH-1:0]      i_signal_orig        ,
           output         wire [SYNC_WIDTH-1:0]      o_signal_sync   
 );

 reg [SYNC_LEVEL-1:0] sync [SYNC_WIDTH-1:0];

 //assign o_signal_sync = sync [ SYNC_LEVEL -1 ];

 genvar i ;
 generate for(i=0;i<SYNC_WIDTH;i=i+1)begin:gen_sync
   always@(posedge i_sys_clk or negedge i_sys_rst_n)
   begin
     if(~i_sys_rst_n)
         sync[i] <= {SYNC_LEVEL{1'b0}};
     else
         sync[i] <= {sync[i][SYNC_LEVEL -2 : 0] , i_signal_orig[i]} ;
   end
 end
 endgenerate

 generate for(i=0;i<SYNC_WIDTH;i=i+1)begin:gen_sync_output
   
    assign o_signal_sync [i] = sync [i][ SYNC_LEVEL -1 ] ;

 end
 endgenerate


 endmodule
                                                                               
