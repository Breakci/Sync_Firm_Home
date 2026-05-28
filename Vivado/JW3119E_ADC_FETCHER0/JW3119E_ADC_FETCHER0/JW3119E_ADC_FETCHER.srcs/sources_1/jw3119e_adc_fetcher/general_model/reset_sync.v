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
// *    File        : reset_sync.v
// *    Author      : LiZhiwei
// *    Date        : 2023年05月22日 星期一 10时57分32秒
// *    Description :
// *
// ****************************************************************************
// *    Version:0.1
// ****************************************************************************
                                                                               
`timescale 1ns/100ps
                                                                               
 module reset_sync #(
           parameter [2:0] SYNC_LEVEL = 3'd2
 )
 (
           input          wire          i_sys_rst_n                ,
           input          wire          i_sys_clk                  ,
           input          wire          i_scan_mode                ,
           input          wire          i_scan_rst_n               ,
           
           output         wire          o_sys_rst_n                

 );

 reg [SYNC_LEVEL-1 : 0] reset_gen ;

 assign o_sys_rst_n = i_scan_mode ? i_scan_rst_n : reset_gen[SYNC_LEVEL-1] ;

 always@(posedge i_sys_clk or negedge i_sys_rst_n)
 begin
   if(~i_sys_rst_n)
     reset_gen <= {SYNC_LEVEL{1'b0}} ;
   else
     reset_gen <= {reset_gen[SYNC_LEVEL-2:0],1'b1} ;
 end

 endmodule
                                                                               
