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
// *    File        : std_cell_wrapper.v
// *    Author      : LiZhiwei
// *    Date        : 2023年11月23日 星期四 14时33分26秒
// *    Description :
// *
// ****************************************************************************
// *    Version:0.2
// ****************************************************************************
 /**************************************************/
 /*******************DELAY CELL*********************/
 /**************************************************/
 module STD_DEL1 (input I, output Z);
 `ifdef SMIC_TEST
    DLY1X1M  U_DLY1X1M( .A (I) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    DEL1V1_V33 U_DEL1V1_V33( .I(I) , .Z (Z) );
 `else
    assign #1 Z = I;
 `endif
 endmodule

 module STD_DEL2 (input I, output Z);
 `ifdef SMIC_TEST
    DLY2X1M  U_DLY2X1M( .A (I) , .Y (Z) );
 `else
    assign #1 Z = I;
 `endif
 endmodule

 module STD_DEL4 (input I, output Z);
 `ifdef SMIC_TEST
    DLY4X1M  U_DLY4X1M( .A (I) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    DEL1V1_V33 U_DEL1V1_V33( .I(I) , .Z (Z) );
 `else
    assign #1.001 Z = I;
 `endif
 endmodule

 /**************************************************/
 /*********************MUX CELL*********************/
 /**************************************************/

 module STD_CK_MUX2 (input I0,I1,S, output Z);
 `ifdef SMIC_TEST
    CLKMX2X2M    U_CLKMUX2X2M( .A (I0) , .B (I1) , .SO(S) , .Y (Z) );
 `elsif SMIC_SCC018V3EBCD_UHD_RVT
    CLKMUX2UHDV4 U_CLKMUX2UHDV4( .I0 (I0) , .I1 (I1) , .S(S) , .Z(Z) );
 `elsif SCC018UMS_HS33_RVT
    CKMUX2V2_V33 U_CKMUX2V2_V33( .I0 (I0) , .I1 (I1) , .S(S) , .Z(Z) );
 `else
    assign Z = S ? I1 : I0;
 `endif
 endmodule

 module STD_MUX2X2 (input I0,I1,S, output Z);
 `ifdef SMIC_TEST
    MX2X2M     U_MX2X2M( .A (I0) , .B (I1) , .SO(S) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    MUX2V2_V33 U_MUX2V2_V33( .I0 (I0) , .I1 (I1) , .S(S) , .Z(Z) );
 `else
    assign Z = S ? I1 : I0;
 `endif
 endmodule

 /**************************************************/
 /*********************INV CELL*********************/
 /**************************************************/

 module STD_CK_INVX1 (input I, output ZN);
 `ifdef SMIC_TEST
    CLKINVX1M U_CLKINVX1M ( .A (I) , .Y (ZN) );
 `elsif SCC018UMS_HS33_RVT
    CLKNV1_V33 U_CLKNV1_V33 ( .I (I) , .ZN (ZN) );
 `else
    assign ZN = ~I;
 `endif
 endmodule

 module STD_CK_INVX4 (input I, output ZN);
 `ifdef SMIC_TEST
    CLKINVX4M U_CLKINVX4M ( .A (I) , .Y (ZN) );
 `elsif SCC018UMS_HS33_RVT
    CLKNV4_V33 U_CLKNV4_V33 ( .I (I) , .ZN (ZN) );
 `else
    assign ZN = ~I;
 `endif
 endmodule

 module STD_INVX1 (input I, output ZN);
 `ifdef SMIC_TEST
    INVX1M U_INVX1M ( .A (I) , .Y (ZN) );
 `elsif SCC018UMS_HS33_RVT
    INV1_V33 U_INV1_V33 ( .I (I) , .ZN (ZN) );
 `else
    assign ZN = ~I;
 `endif
 endmodule

 module STD_INVX4 (input I, output ZN);
 `ifdef SMIC_TEST
    INVX4M U_INVX4M ( .A (I) , .Y (ZN) );
 `elsif SCC018UMS_HS33_RVT
    INV4_V33 U_INV4_V33 ( .I (I) , .ZN (ZN) );
 `else
    assign ZN = ~I;
 `endif
 endmodule

 /**************************************************/
 /*********************BUF CELL*********************/
 /**************************************************/

 module STD_CK_BUFX1 (input I, output Z);
 `ifdef SMIC_TEST
    CLKBUFX1M U_CLKBUFX1M ( .A (I) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    CLKBUFV1_V33 U_CLKBUFV1_V33 ( .I (I) , .Z (Z) );
 `else
    assign Z = I;
 `endif
 endmodule

 module STD_CK_BUFX4 (input I, output Z);
 `ifdef SMIC_TEST
    CLKBUFX4M U_CLKBUFX4M ( .A (I) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    CLKBUFV4_V33 U_CLKBUFV4_V33 ( .I (I) , .Z (Z) );
 `else
    assign Z = I;
 `endif
 endmodule

 module STD_BUFX1 (input I, output Z);
 `ifdef SMIC_TEST
    BUFX2M U_BUFX2M ( .A (I) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    BUFV1_V33 U_BUFV1_V33 ( .I (I) , .Z (Z) );
 `else
    assign Z = I;
 `endif
 endmodule

 module STD_BUFX4 (input I, output Z);
 `ifdef SMIC_TEST
    BUFX4M U_BUFX4M ( .A (I) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    BUFV4_V33 U_BUFV4_V33 ( .I (I) , .Z (Z) );
 `else
    assign Z = I;
 `endif
 endmodule

 /**************************************************/
 /*********************OR CELL**********************/
 /**************************************************/

 module STD_OR2X1 (input A1,A2, output Z);
 `ifdef SMIC_TEST
    OR2X1M  U_OR2X1M  ( .A (A1) , .B (A2) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    OR2V1_V33 U_OR2V1_V33 ( .A1 (A1) , .A2 (A2) , .Z (Z) );
 `else
    assign Z = A1 | A2;
 `endif
 endmodule

 module STD_OR2X2 (input A1,A2, output Z);
 `ifdef SMIC_TEST
    OR2X2M  U_OR2X2M  ( .A (A1) , .B (A2) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    OR2V2_V33 U_OR2V2_V33 ( .A1 (A1) , .A2 (A2) , .Z (Z) );
 `else
    assign Z = A1 | A2;
 `endif
 endmodule

 module STD_OR2X4 (input A1,A2, output Z);
 `ifdef SMIC_TEST
    OR2X4M  U_OR2X4M  ( .A (A1) , .B (A2) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    OR2V4_V33 U_OR2V4_V33 ( .A1 (A1) , .A2 (A2) , .Z (Z) );
 `else
    assign Z = A1 | A2;
 `endif
 endmodule

// module STD_CK_OR2X1 (input A1,A2 output Z);
// `ifdef SCC018UMS_HS33_RVT
//    
// `else
//    assign Z = A1 | A2;
// `endif
// endmodule

 /**************************************************/
 /********************AND CELL**********************/
 /**************************************************/
 
 module STD_AND2X1 (input A1,A2, output Z);
 `ifdef SMIC_TEST
    AND2X1M  U_AND2X1M  ( .A (A1) , .B (A2) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    AND2V1_V33 U_AND2V1_V33 ( .A1 (A1) , .A2 (A2) , .Z (Z) );
 `else
    assign Z = A1 & A2;
 `endif
 endmodule

 module STD_AND2X4 (input A1,A2, output Z);
 `ifdef SMIC_TEST
    AND2X4M  U_AND2X4M  ( .A (A1) , .B (A2) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    AND2V4_V33 U_AND2V4_V33 ( .A1 (A1) , .A2 (A2) , .Z (Z) );
 `else
    assign Z = A1 & A2;
 `endif
 endmodule

 module STD_CK_AND2X2 (input A1,A2, output Z);
 `ifdef SMIC_TEST
    CLKAND2X2M  U_CLKAND2X2M  ( .A (A1) , .B (A2) , .Y (Z) );
 `elsif SCC018UMS_HS33_RVT
    CLKAND2V2_V33 U_CLKAND2V2_V33 ( .A1 (A1) , .A2 (A2) , .Z (Z) );
 `else
    assign Z = A1 & A2;
 `endif
 endmodule

 /**************************************************/
 /*****************CLKGATE CELL*********************/
 /**************************************************/

 module STD_CK_GATEX2 (input CK,E,TE, output Q);
 `ifdef SMIC_TEST
    TLATNTSCAX2M  U_TLATNTSCAX2M  ( .CK (CK) , .E (E) , .SE (TE) , .ECK (Q) );
 `elsif SCC018UMS_HS33_RVT
    CLKLANQV2_V33 U_CLKLANQV2_V33 ( .CK (CK) , .E (E) , .TE (TE) , .Q (Q) );
 `else
    reg gate_latch;
	 always@(*)begin
	   if(~CK)begin
			gate_latch = E | TE ;
		end
		else
			gate_latch = gate_latch;
	 end
	 assign Q = gate_latch & CK ;
 `endif
 endmodule

 module STD_CK_GATEX4 (input CK,E,TE, output Q);
 `ifdef SMIC_TEST
    TLATNTSCAX4M  U_TLATNTSCAX4M  ( .CK (CK) , .E (E) , .SE (TE) , .ECK (Q) );
 `elsif SCC018UMS_HS33_RVT
    CLKLANQV4_V33 U_CLKLANQV4_V33 ( .CK (CK) , .E (E) , .TE (TE) , .Q (Q) );
 `else
    reg gate_latch;
	 always@(*)begin
	   if(~CK)begin
			gate_latch = E | TE ;
		end
		else
			gate_latch = gate_latch;
	 end
	 assign Q = gate_latch & CK ;
 `endif
 endmodule

 /**************************************************/
 /**********************FILTER**********************/
 /**************************************************/

 module ANA_IN_DEGLITCH_LOW_ACT #(
        parameter DELAYX4_NUM = 16
 )
 (
        input   in,
		  output  out 
 );
 
 wire [DELAYX4_NUM-1:0] buff_out  ;
 wire [DELAYX4_NUM-1:0] or2_out   ;
 wire [DELAYX4_NUM-1:0] delay_out ;
 wire                   ana_in_buf;

 STD_BUFX4 U_RESET_IN_BUF ( .I (in)          ,   .Z(ana_in_buf)  );
 STD_DEL4  U_RESET_DEL4_0 ( .I (ana_in_buf)  ,   .Z(delay_out[0]));
 STD_BUFX1 U_RESET_BUFF_0 ( .I (delay_out[0]),   .Z(buff_out[0]) );
 assign or2_out[0] = buff_out[0];
 genvar i;
 generate
     for(i = 1; i < DELAYX4_NUM ; i = i+1)begin:gen_del
        STD_DEL4   U_RESET_DEL4 ( .I   (buff_out[i-1]) , .Z   (delay_out[i]) );
		  STD_BUFX1  U_RESET_BUFF ( .I   (delay_out[i] ) , .Z   (buff_out[i])  );
		  STD_OR2X1  U_STD_OR2X1  ( .A1  (or2_out[i-1] ) , .A2  (buff_out[i]) , .Z (or2_out[i]) );
     end
 endgenerate

 STD_OR2X1 U_STD_OR2X1_OUT ( .A1 (ana_in_buf) , .A2 (or2_out[DELAYX4_NUM-1]) , .Z (out) );

 endmodule

 module ANA_IN_DEGLITCH_HIGH_ACT #(
        parameter DELAYX4_NUM = 16
 )
 (
        input   in,
		  output  out 
 );
 
 wire [DELAYX4_NUM-1:0] buff_out  ;
 wire [DELAYX4_NUM-1:0] and2_out  ;
 wire [DELAYX4_NUM-1:0] delay_out ;
 wire                   ana_in_buf;

 STD_BUFX4 U_RESET_IN_BUF ( .I (in)          ,   .Z(ana_in_buf)  );
 STD_DEL4  U_RESET_DEL4_0 ( .I (ana_in_buf)  ,   .Z(delay_out[0]));
 STD_BUFX1 U_RESET_BUFF_0 ( .I (delay_out[0]),   .Z(buff_out[0]) );
 assign and2_out[0] = buff_out[0];
 genvar i;
 generate
     for(i = 1; i < DELAYX4_NUM ; i = i+1)begin:gen_del
        STD_DEL4    U_RESET_DEL4 ( .I   (buff_out[i-1]) , .Z   (delay_out[i]) );
		  STD_BUFX1   U_RESET_BUFF ( .I   (delay_out[i] ) , .Z   (buff_out[i])  );
		  STD_AND2X1  U_STD_AND2X1 ( .A1  (and2_out[i-1] ) , .A2  (buff_out[i]) , .Z (and2_out[i]) );
     end
 endgenerate

 STD_AND2X1 U_STD_AND2X1_OUT ( .A1 (ana_in_buf) , .A2 (and2_out[DELAYX4_NUM-1]) , .Z (out) );

 endmodule















                                                                               
