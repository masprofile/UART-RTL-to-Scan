/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Fri Dec 18 08:40:02 2026
/////////////////////////////////////////////////////////////


module UART_TX_core_test_1 ( CLK, RST, PAR_TYP, PAR_EN, P_DATA, DATA_VALID, 
        TX_OUT, Busy, test_si, test_se );
  input [7:0] P_DATA;
  input CLK, RST, PAR_TYP, PAR_EN, DATA_VALID, test_si, test_se;
  output TX_OUT, Busy;
  wire   n2, n5, n7, n9, n10, n11, n12, n13, n14, n15, n17, n19, n22, n24, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n50, n61, n62, n63, n64,
         n65, n66, n67, n57, n58, n59, n60, n68, n69, n70, n71, n72, n73, n74,
         n75, n76, n77, n78, n79, n80, n81, n82, n83, n85, n86, n87, n88, n89,
         n90, n91, n92, n93, n94, n95;
  wire   [8:0] shift;
  wire   [3:0] left;

  SDFFSQX2M TX_OUT_reg ( .D(n61), .SI(n85), .SE(test_se), .CK(CLK), .SN(RST), 
        .Q(TX_OUT) );
  SDFFRX1M shift_reg_9_ ( .D(n50), .SI(n82), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(n85), .QN(n78) );
  SDFFRX1M left_reg_2_ ( .D(n63), .SI(left[1]), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(n95), .QN(n81) );
  SDFFRX1M left_reg_1_ ( .D(n64), .SI(left[0]), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(left[1]), .QN(n80) );
  SDFFRX1M left_reg_3_ ( .D(n66), .SI(n95), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(left[3]), .QN(n94) );
  SDFFRX1M left_reg_0_ ( .D(n65), .SI(n75), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(left[0]), .QN(n79) );
  SDFFRX1M shift_reg_7_ ( .D(n60), .SI(n87), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(shift[7]), .QN(n86) );
  SDFFRX1M shift_reg_6_ ( .D(n68), .SI(n88), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(shift[6]), .QN(n87) );
  SDFFRX1M shift_reg_5_ ( .D(n69), .SI(n89), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(shift[5]), .QN(n88) );
  SDFFRX1M shift_reg_4_ ( .D(n70), .SI(n90), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(shift[4]), .QN(n89) );
  SDFFRX1M shift_reg_3_ ( .D(n71), .SI(n91), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(shift[3]), .QN(n90) );
  SDFFRX1M shift_reg_2_ ( .D(n72), .SI(n92), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(shift[2]), .QN(n91) );
  SDFFRX1M shift_reg_1_ ( .D(n73), .SI(n93), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(shift[1]), .QN(n92) );
  SDFFRX1M shift_reg_0_ ( .D(n74), .SI(n94), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(shift[0]), .QN(n93) );
  SDFFRX1M shift_reg_8_ ( .D(n62), .SI(n86), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(shift[8]), .QN(n82) );
  SDFFRX2M Busy_reg ( .D(n67), .SI(test_si), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(Busy), .QN(n75) );
  OAI21X2M U18 ( .A0(n5), .A1(n79), .B0(n58), .Y(n22) );
  OAI22X1M U19 ( .A0(n15), .A1(n81), .B0(n17), .B1(n5), .Y(n63) );
  INVX2M U20 ( .A(n10), .Y(n59) );
  INVX2M U21 ( .A(n27), .Y(n77) );
  INVX2M U22 ( .A(n57), .Y(n58) );
  XNOR2X2M U23 ( .A(n75), .B(n26), .Y(n67) );
  NOR2X2M U24 ( .A(n27), .B(n76), .Y(n26) );
  NAND2X2M U25 ( .A(n78), .B(n57), .Y(n50) );
  NAND3X2M U26 ( .A(n80), .B(n81), .C(n79), .Y(n17) );
  INVX2M U27 ( .A(n5), .Y(n76) );
  OAI222X1M U28 ( .A0(PAR_EN), .A1(n59), .B0(n79), .B1(n77), .C0(left[0]), 
        .C1(n5), .Y(n65) );
  NOR2X2M U29 ( .A(n57), .B(Busy), .Y(n10) );
  OAI221X1M U30 ( .A0(n58), .A1(n82), .B0(n5), .B1(n78), .C0(n7), .Y(n62) );
  OAI21X2M U31 ( .A0(n83), .A1(n9), .B0(n10), .Y(n7) );
  XOR3XLM U32 ( .A(n11), .B(n12), .C(PAR_TYP), .Y(n9) );
  NOR2X2M U33 ( .A(DATA_VALID), .B(Busy), .Y(n27) );
  AOI21X2M U34 ( .A0(n76), .A1(left[1]), .B0(n22), .Y(n15) );
  XOR3XLM U35 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n13), .Y(n12) );
  CLKXOR2X2M U36 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n13) );
  XOR3XLM U37 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n14), .Y(n11) );
  CLKXOR2X2M U38 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n14) );
  OAI21X2M U39 ( .A0(n83), .A1(n59), .B0(n19), .Y(n64) );
  AOI32X1M U40 ( .A0(n79), .A1(n80), .A2(n76), .B0(left[1]), .B1(n22), .Y(n19)
         );
  BUFX2M U41 ( .A(n2), .Y(n57) );
  OAI31X1M U42 ( .A0(n75), .A1(left[3]), .A2(n17), .B0(n77), .Y(n2) );
  INVX2M U43 ( .A(n28), .Y(n74) );
  AOI222X1M U44 ( .A0(n57), .A1(shift[0]), .B0(P_DATA[0]), .B1(n10), .C0(n76), 
        .C1(shift[1]), .Y(n28) );
  INVX2M U45 ( .A(n29), .Y(n73) );
  AOI222X1M U46 ( .A0(n57), .A1(shift[1]), .B0(P_DATA[1]), .B1(n10), .C0(n76), 
        .C1(shift[2]), .Y(n29) );
  INVX2M U47 ( .A(n30), .Y(n72) );
  AOI222X1M U48 ( .A0(n57), .A1(shift[2]), .B0(P_DATA[2]), .B1(n10), .C0(n76), 
        .C1(shift[3]), .Y(n30) );
  INVX2M U49 ( .A(n31), .Y(n71) );
  AOI222X1M U50 ( .A0(n57), .A1(shift[3]), .B0(P_DATA[3]), .B1(n10), .C0(n76), 
        .C1(shift[4]), .Y(n31) );
  INVX2M U51 ( .A(n32), .Y(n70) );
  AOI222X1M U52 ( .A0(n57), .A1(shift[4]), .B0(P_DATA[4]), .B1(n10), .C0(n76), 
        .C1(shift[5]), .Y(n32) );
  INVX2M U53 ( .A(n33), .Y(n69) );
  AOI222X1M U70 ( .A0(n57), .A1(shift[5]), .B0(P_DATA[5]), .B1(n10), .C0(n76), 
        .C1(shift[6]), .Y(n33) );
  INVX2M U71 ( .A(n34), .Y(n68) );
  AOI222X1M U72 ( .A0(n57), .A1(shift[6]), .B0(P_DATA[6]), .B1(n10), .C0(n76), 
        .C1(shift[7]), .Y(n34) );
  INVX2M U73 ( .A(n35), .Y(n60) );
  AOI222X1M U74 ( .A0(n57), .A1(shift[7]), .B0(P_DATA[7]), .B1(n10), .C0(n76), 
        .C1(shift[8]), .Y(n35) );
  AO22X1M U75 ( .A0(n76), .A1(shift[0]), .B0(n57), .B1(TX_OUT), .Y(n61) );
  NAND2X2M U76 ( .A(n59), .B(n24), .Y(n66) );
  OAI2BB1X2M U77 ( .A0N(n81), .A1N(n15), .B0(left[3]), .Y(n24) );
  INVX2M U78 ( .A(PAR_EN), .Y(n83) );
  OAI21X2M U79 ( .A0(left[3]), .A1(n17), .B0(Busy), .Y(n5) );
endmodule


module UART_TX ( CLK, RST, PAR_TYP, PAR_EN, P_DATA, DATA_VALID, TX_OUT, Busy, 
        SI, SE, test_mode, scan_clk, scan_rst, SO );
  input [7:0] P_DATA;
  input CLK, RST, PAR_TYP, PAR_EN, DATA_VALID, SI, SE, test_mode, scan_clk,
         scan_rst;
  output TX_OUT, Busy, SO;
  wire   core_clk, core_rst;

  MX2X2M U3 ( .A(RST), .B(scan_rst), .S0(test_mode), .Y(core_rst) );
  MX2X2M U4 ( .A(CLK), .B(scan_clk), .S0(test_mode), .Y(core_clk) );
  UART_TX_core_test_1 core ( .CLK(core_clk), .RST(core_rst), .PAR_TYP(PAR_TYP), 
        .PAR_EN(PAR_EN), .P_DATA(P_DATA), .DATA_VALID(DATA_VALID), .TX_OUT(SO), 
        .Busy(Busy), .test_si(SI), .test_se(SE) );
  BUFX2M U5 ( .A(SO), .Y(TX_OUT) );
endmodule

