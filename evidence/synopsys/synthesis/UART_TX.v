/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Fri Dec 18 08:29:33 2026
/////////////////////////////////////////////////////////////


module UART_TX ( CLK, RST, PAR_TYP, PAR_EN, P_DATA, DATA_VALID, TX_OUT, Busy
 );
  input [7:0] P_DATA;
  input CLK, RST, PAR_TYP, PAR_EN, DATA_VALID;
  output TX_OUT, Busy;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48;
  wire   [9:0] shift;
  wire   [3:0] left;

  OAI22X1M U3 ( .A0(n1), .A1(n2), .B0(n3), .B1(n4), .Y(n44) );
  OAI2BB1X1M U4 ( .A0N(n5), .A1N(PAR_EN), .B0(n6), .Y(n45) );
  AOI32X1M U5 ( .A0(n7), .A1(n8), .A2(n9), .B0(left[1]), .B1(n10), .Y(n6) );
  OAI222X1M U6 ( .A0(left[0]), .A1(n4), .B0(n7), .B1(n11), .C0(PAR_EN), .C1(
        n12), .Y(n46) );
  CLKNAND2X2M U7 ( .A(n12), .B(n13), .Y(n47) );
  OAI2BB1X1M U8 ( .A0N(n2), .A1N(n1), .B0(left[3]), .Y(n13) );
  AOI21X1M U9 ( .A0(n9), .A1(left[1]), .B0(n10), .Y(n1) );
  AO21XLM U10 ( .A0(n9), .A1(left[0]), .B0(n14), .Y(n10) );
  XNOR2X1M U11 ( .A(n15), .B(n16), .Y(n48) );
  NOR2X1M U12 ( .A(n17), .B(n9), .Y(n16) );
  NAND2BX1M U13 ( .AN(shift[9]), .B(n14), .Y(n33) );
  CLKINVX1M U14 ( .A(n18), .Y(n34) );
  AOI222X1M U15 ( .A0(n5), .A1(P_DATA[0]), .B0(n9), .B1(shift[1]), .C0(n14), 
        .C1(shift[0]), .Y(n18) );
  CLKINVX1M U16 ( .A(n19), .Y(n35) );
  AOI222X1M U17 ( .A0(n5), .A1(P_DATA[1]), .B0(n9), .B1(shift[2]), .C0(n14), 
        .C1(shift[1]), .Y(n19) );
  CLKINVX1M U18 ( .A(n20), .Y(n36) );
  AOI222X1M U19 ( .A0(n5), .A1(P_DATA[2]), .B0(n9), .B1(shift[3]), .C0(n14), 
        .C1(shift[2]), .Y(n20) );
  CLKINVX1M U20 ( .A(n21), .Y(n37) );
  AOI222X1M U21 ( .A0(n5), .A1(P_DATA[3]), .B0(n9), .B1(shift[4]), .C0(n14), 
        .C1(shift[3]), .Y(n21) );
  CLKINVX1M U22 ( .A(n22), .Y(n38) );
  AOI222X1M U23 ( .A0(n5), .A1(P_DATA[4]), .B0(n9), .B1(shift[5]), .C0(n14), 
        .C1(shift[4]), .Y(n22) );
  CLKINVX1M U24 ( .A(n23), .Y(n39) );
  AOI222X1M U25 ( .A0(n5), .A1(P_DATA[5]), .B0(n9), .B1(shift[6]), .C0(n14), 
        .C1(shift[5]), .Y(n23) );
  CLKINVX1M U26 ( .A(n24), .Y(n40) );
  AOI222X1M U27 ( .A0(n5), .A1(P_DATA[6]), .B0(n9), .B1(shift[7]), .C0(n14), 
        .C1(shift[6]), .Y(n24) );
  CLKINVX1M U28 ( .A(n25), .Y(n41) );
  AOI222X1M U29 ( .A0(n5), .A1(P_DATA[7]), .B0(n9), .B1(shift[8]), .C0(n14), 
        .C1(shift[7]), .Y(n25) );
  AO22X1M U30 ( .A0(n9), .A1(shift[0]), .B0(TX_OUT), .B1(n14), .Y(n42) );
  CLKINVX1M U31 ( .A(n26), .Y(n43) );
  AOI221XLM U32 ( .A0(n9), .A1(shift[9]), .B0(n14), .B1(shift[8]), .C0(n27), 
        .Y(n26) );
  AOI2B1X1M U33 ( .A1N(n28), .A0(PAR_EN), .B0(n12), .Y(n27) );
  CLKINVX1M U34 ( .A(n5), .Y(n12) );
  XOR3XLM U36 ( .A(n29), .B(n30), .C(PAR_TYP), .Y(n28) );
  XOR3XLM U37 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n31), .Y(n30) );
  CLKXOR2X2M U38 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n31) );
  XOR3XLM U39 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n32), .Y(n29) );
  CLKXOR2X2M U40 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n32) );
  CLKINVX1M U42 ( .A(n17), .Y(n11) );
  NOR2X1M U43 ( .A(DATA_VALID), .B(Busy), .Y(n17) );
  OAI21X1M U46 ( .A0(left[3]), .A1(n3), .B0(Busy), .Y(n4) );
  NAND3X1M U47 ( .A(n8), .B(n2), .C(n7), .Y(n3) );
  CLKINVX1M U48 ( .A(left[0]), .Y(n7) );
  CLKINVX1M U49 ( .A(left[2]), .Y(n2) );
  CLKINVX1M U50 ( .A(left[1]), .Y(n8) );
  DFFRQX2M shift_reg_9_ ( .D(n33), .CK(CLK), .RN(RST), .Q(shift[9]) );
  DFFRQX2M shift_reg_0_ ( .D(n34), .CK(CLK), .RN(RST), .Q(shift[0]) );
  DFFRQX2M shift_reg_8_ ( .D(n43), .CK(CLK), .RN(RST), .Q(shift[8]) );
  DFFRQX2M shift_reg_7_ ( .D(n41), .CK(CLK), .RN(RST), .Q(shift[7]) );
  DFFRQX2M shift_reg_6_ ( .D(n40), .CK(CLK), .RN(RST), .Q(shift[6]) );
  DFFRQX2M shift_reg_5_ ( .D(n39), .CK(CLK), .RN(RST), .Q(shift[5]) );
  DFFRQX2M shift_reg_4_ ( .D(n38), .CK(CLK), .RN(RST), .Q(shift[4]) );
  DFFRQX2M shift_reg_3_ ( .D(n37), .CK(CLK), .RN(RST), .Q(shift[3]) );
  DFFRQX2M shift_reg_2_ ( .D(n36), .CK(CLK), .RN(RST), .Q(shift[2]) );
  DFFRQX2M shift_reg_1_ ( .D(n35), .CK(CLK), .RN(RST), .Q(shift[1]) );
  DFFRQX2M left_reg_3_ ( .D(n47), .CK(CLK), .RN(RST), .Q(left[3]) );
  DFFRQX2M left_reg_2_ ( .D(n44), .CK(CLK), .RN(RST), .Q(left[2]) );
  DFFRQX2M left_reg_0_ ( .D(n46), .CK(CLK), .RN(RST), .Q(left[0]) );
  DFFRQX2M left_reg_1_ ( .D(n45), .CK(CLK), .RN(RST), .Q(left[1]) );
  DFFSQX2M TX_OUT_reg ( .D(n42), .CK(CLK), .SN(RST), .Q(TX_OUT) );
  DFFRX2M Busy_reg ( .D(n48), .CK(CLK), .RN(RST), .Q(Busy), .QN(n15) );
  INVX2M U51 ( .A(n4), .Y(n9) );
  OAI31X1M U52 ( .A0(n15), .A1(left[3]), .A2(n3), .B0(n11), .Y(n14) );
  NOR2X2M U53 ( .A(n14), .B(Busy), .Y(n5) );
endmodule

