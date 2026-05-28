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
// *    File        : posedge_det.v
// *    Author      : LiZhiwei
// *    Date        : 2023年05月29日 星期一 20时33分38秒
// *    Description :
// *
// ****************************************************************************
// *    Version:0.1
// ****************************************************************************
                                                                               
`timescale 1ns/100ps
                                                                               
 module posedge_det #(
           parameter DET_LOW_DFF   = 1 ,
           parameter DET_HIGH_DFF  = 1 
 )
 (
           input          wire          i_sys_rst_n                ,
           input          wire          i_sys_clk                  ,

           input          wire          i_signal                   ,
           output         wire          o_posedge
 );

 parameter [4:0] DFF_NUMBER = DET_LOW_DFF + DET_HIGH_DFF ;
    
 reg [DFF_NUMBER -1 :0] edge_det;
 assign    o_posedge = (~(|edge_det[DFF_NUMBER -1 : DET_HIGH_DFF])) & (&edge_det[DET_HIGH_DFF -1 :0]);
 always@(posedge i_sys_clk or negedge i_sys_rst_n)
 begin
   if(~i_sys_rst_n)
       edge_det <= {DFF_NUMBER{1'b0}};
   else
       edge_det <= {edge_det[DFF_NUMBER -2 : 0],i_signal};
 end

 endmodule

