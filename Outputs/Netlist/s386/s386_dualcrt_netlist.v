/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : V-2023.12-SP4
// Date      : Thu Oct 29 12:02:36 2026
/////////////////////////////////////////////////////////////


module s386_dual_corr ( clk, rst_n, scan_in, scan_en, seg_sel, scan_test_en, 
        scan_out, v0, v1, v2, v3, v4, v5, v6, v13_D_6, v13_D_7, v13_D_8, 
        v13_D_9, v13_D_10, v13_D_11, v13_D_12 );
  input clk, rst_n, scan_in, scan_en, seg_sel, scan_test_en, v0, v1, v2, v3,
         v4, v5, v6;
  output scan_out, v13_D_6, v13_D_7, v13_D_8, v13_D_9, v13_D_10, v13_D_11,
         v13_D_12;
  wire   n144, en_seg1, gclk_seg0, gclk_seg1, Lv13_D_12, Lv13_D_10, Lv13_D_8,
         DFF_0_mux_out, DFF_5_mux_out, DFF_4_mux_out, DFF_3_mux_out,
         DFF_2_mux_out, DFF_1_mux_out, n65, n66, n67, n68, n71, n75, n77, n79,
         n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94,
         n95, n96, n97, n98, n99, n100, n101, n102, n103, n104, n105, n106,
         n107, n108, n109, n110, n111, n112, n113, n114, n115, n116, n117,
         n118, n119, n120, n121, n122, n123, n124, n125, n126, n127, n128,
         n129, n130, n131, n132, n133, n134, n135, n136, n137, n138, n139,
         n140, n141, n142, n143;
  wire   [4:0] scan_chain;

  CKLNQD1HPBWP ICG_SEG0 ( .CP(clk), .E(1'b1), .TE(scan_test_en), .Q(gclk_seg0)
         );
  CKLNQD1HPBWP ICG_SEG1 ( .CP(clk), .E(en_seg1), .TE(scan_test_en), .Q(
        gclk_seg1) );
  DFCNQD1HPBWP DFF_1_q_core_reg ( .D(DFF_1_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[1]) );
  DFCNQD1HPBWP DFF_2_q_core_reg ( .D(DFF_2_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[2]) );
  DFCNQD1HPBWP DFF_3_q_core_reg ( .D(DFF_3_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[3]) );
  DFCNQD1HPBWP DFF_4_q_core_reg ( .D(DFF_4_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[4]) );
  DFCNQD1HPBWP DFF_0_q_core_reg ( .D(DFF_0_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[0]) );
  DFCNQD1HPBWP DFF_5_q_core_reg ( .D(DFF_5_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(n144) );
  OAI21D0HPBWP U79 ( .A1(n137), .A2(n122), .B(n102), .ZN(n65) );
  AN3D0HPBWP U80 ( .A1(n112), .A2(n100), .A3(n99), .Z(n66) );
  AO221D0HPBWP U81 ( .A1(n92), .A2(n91), .B1(n90), .B2(n91), .C(n89), .Z(n67)
         );
  OA31D0HPBWP U82 ( .A1(v1), .A2(n84), .A3(n83), .B(n100), .Z(n68) );
  INVD12HPBWP U83 ( .I(n66), .ZN(v13_D_11) );
  INVD12HPBWP U84 ( .I(n65), .ZN(v13_D_7) );
  INVD0HPBWP U85 ( .I(Lv13_D_10), .ZN(n71) );
  INVD12HPBWP U86 ( .I(n71), .ZN(v13_D_10) );
  INVD12HPBWP U87 ( .I(n67), .ZN(v13_D_6) );
  INVD12HPBWP U88 ( .I(n68), .ZN(v13_D_9) );
  INVD0HPBWP U89 ( .I(Lv13_D_8), .ZN(n75) );
  INVD12HPBWP U90 ( .I(n75), .ZN(v13_D_8) );
  INVD0HPBWP U91 ( .I(Lv13_D_12), .ZN(n77) );
  INVD12HPBWP U92 ( .I(n77), .ZN(v13_D_12) );
  INVD0HPBWP U93 ( .I(n144), .ZN(n79) );
  INVD12HPBWP U94 ( .I(n79), .ZN(scan_out) );
  CKND2D0HPBWP U95 ( .A1(scan_out), .A2(n143), .ZN(n128) );
  INVD0HPBWP U96 ( .I(scan_en), .ZN(n143) );
  CKND2D0HPBWP U97 ( .A1(scan_chain[2]), .A2(n143), .ZN(n96) );
  INVD0HPBWP U98 ( .I(n96), .ZN(n116) );
  INVD0HPBWP U99 ( .I(scan_chain[0]), .ZN(n126) );
  NR2D0HPBWP U100 ( .A1(n126), .A2(scan_en), .ZN(n87) );
  CKND2D0HPBWP U101 ( .A1(scan_chain[1]), .A2(n143), .ZN(n135) );
  INVD0HPBWP U102 ( .I(n135), .ZN(n140) );
  CKND2D0HPBWP U103 ( .A1(scan_chain[4]), .A2(n143), .ZN(n133) );
  CKND2D0HPBWP U104 ( .A1(n128), .A2(n133), .ZN(n93) );
  NR3D0HPBWP U105 ( .A1(n87), .A2(n140), .A3(n93), .ZN(n111) );
  INVD0HPBWP U106 ( .I(scan_chain[3]), .ZN(n142) );
  NR2D0HPBWP U107 ( .A1(n142), .A2(scan_en), .ZN(n95) );
  INVD0HPBWP U108 ( .I(n95), .ZN(n115) );
  ND4D0HPBWP U109 ( .A1(n116), .A2(v0), .A3(n111), .A4(n115), .ZN(n100) );
  NR2D0HPBWP U110 ( .A1(n100), .A2(v6), .ZN(Lv13_D_8) );
  INVD0HPBWP U111 ( .I(n128), .ZN(n134) );
  AN3D0HPBWP U112 ( .A1(n133), .A2(n134), .A3(n140), .Z(n137) );
  NR4D0HPBWP U113 ( .A1(n133), .A2(n140), .A3(v3), .A4(v4), .ZN(n122) );
  INVD0HPBWP U114 ( .I(v1), .ZN(n94) );
  CKND2D0HPBWP U115 ( .A1(v0), .A2(n94), .ZN(n110) );
  CKND2D0HPBWP U116 ( .A1(n115), .A2(n96), .ZN(n82) );
  NR2D0HPBWP U117 ( .A1(n110), .A2(n82), .ZN(n107) );
  INVD0HPBWP U118 ( .I(n107), .ZN(n89) );
  NR2D0HPBWP U119 ( .A1(n89), .A2(n87), .ZN(n102) );
  AOI32D0HPBWP U120 ( .A1(v0), .A2(n111), .A3(v5), .B1(n96), .B2(n111), .ZN(
        n81) );
  NR3D0HPBWP U121 ( .A1(n115), .A2(n94), .A3(n81), .ZN(Lv13_D_10) );
  INVD0HPBWP U122 ( .I(v4), .ZN(n84) );
  NR2D0HPBWP U123 ( .A1(n82), .A2(n87), .ZN(n98) );
  NR2D0HPBWP U124 ( .A1(n133), .A2(v3), .ZN(n85) );
  ND4D0HPBWP U125 ( .A1(n98), .A2(n85), .A3(n135), .A4(n128), .ZN(n83) );
  INVD0HPBWP U126 ( .I(n85), .ZN(n86) );
  OAI222D0HPBWP U127 ( .A1(n134), .A2(v2), .B1(n134), .B2(n86), .C1(n86), .C2(
        v4), .ZN(n92) );
  INVD0HPBWP U128 ( .I(n87), .ZN(n88) );
  NR2D0HPBWP U129 ( .A1(n93), .A2(n88), .ZN(n106) );
  ND3D0HPBWP U130 ( .A1(n140), .A2(v5), .A3(n106), .ZN(n91) );
  CKND2D0HPBWP U131 ( .A1(n88), .A2(n135), .ZN(n90) );
  AOI221D0HPBWP U132 ( .A1(n95), .A2(v0), .B1(n94), .B2(v0), .C(n93), .ZN(n97)
         );
  AOI22D0HPBWP U133 ( .A1(n98), .A2(n110), .B1(n97), .B2(n96), .ZN(n112) );
  NR3D0HPBWP U134 ( .A1(n135), .A2(n128), .A3(n133), .ZN(n104) );
  OAI21D0HPBWP U135 ( .A1(n122), .A2(n104), .B(n98), .ZN(n99) );
  INVD0HPBWP U136 ( .I(v5), .ZN(n117) );
  CKND2D0HPBWP U137 ( .A1(n116), .A2(n111), .ZN(n101) );
  NR4D0HPBWP U138 ( .A1(v0), .A2(n115), .A3(n117), .A4(n101), .ZN(Lv13_D_12)
         );
  AOI221D0HPBWP U139 ( .A1(n128), .A2(n140), .B1(n133), .B2(n140), .C(n122), 
        .ZN(n103) );
  CKND2D0HPBWP U140 ( .A1(n102), .A2(n143), .ZN(n139) );
  MOAI22D0HPBWP U141 ( .A1(n103), .A2(n139), .B1(scan_en), .B2(scan_chain[4]), 
        .ZN(DFF_5_mux_out) );
  CKND2D0HPBWP U142 ( .A1(v2), .A2(n128), .ZN(n129) );
  INVD0HPBWP U143 ( .I(n129), .ZN(n105) );
  INR2D0HPBWP U144 ( .A1(v3), .B1(n133), .ZN(n130) );
  AOI31D0HPBWP U145 ( .A1(n105), .A2(n130), .A3(n135), .B(n104), .ZN(n109) );
  CKND2D0HPBWP U146 ( .A1(n107), .A2(n106), .ZN(n141) );
  IND2D0HPBWP U147 ( .A1(n141), .B1(n140), .ZN(n125) );
  CKND2D0HPBWP U148 ( .A1(scan_en), .A2(scan_in), .ZN(n108) );
  OAI211D0HPBWP U149 ( .A1(n109), .A2(n139), .B(n125), .C(n108), .ZN(
        DFF_0_mux_out) );
  INVD0HPBWP U150 ( .I(v0), .ZN(n114) );
  CKND2D0HPBWP U151 ( .A1(n111), .A2(n110), .ZN(n119) );
  AOI221D0HPBWP U152 ( .A1(v5), .A2(n114), .B1(n115), .B2(n114), .C(n119), 
        .ZN(n113) );
  CKND2D0HPBWP U153 ( .A1(n112), .A2(n143), .ZN(n120) );
  OA22D0HPBWP U154 ( .A1(scan_chain[2]), .A2(n143), .B1(n113), .B2(n120), .Z(
        DFF_3_mux_out) );
  AOI211D0HPBWP U155 ( .A1(n117), .A2(n116), .B(n115), .C(n114), .ZN(n118) );
  NR2D0HPBWP U156 ( .A1(n119), .A2(n118), .ZN(n121) );
  OA22D0HPBWP U157 ( .A1(n143), .A2(scan_chain[1]), .B1(n121), .B2(n120), .Z(
        DFF_2_mux_out) );
  CKND2D0HPBWP U158 ( .A1(v2), .A2(n133), .ZN(n127) );
  INVD0HPBWP U159 ( .I(n127), .ZN(n123) );
  AOI211D0HPBWP U160 ( .A1(n135), .A2(n123), .B(n122), .C(n134), .ZN(n124) );
  OAI222D0HPBWP U161 ( .A1(n126), .A2(n143), .B1(n125), .B2(v5), .C1(n139), 
        .C2(n124), .ZN(DFF_1_mux_out) );
  CKND2D0HPBWP U162 ( .A1(n128), .A2(n127), .ZN(n131) );
  AOI22D0HPBWP U163 ( .A1(v4), .A2(n131), .B1(n130), .B2(n129), .ZN(n132) );
  OAI32D0HPBWP U164 ( .A1(n135), .A2(n134), .A3(n133), .B1(n140), .B2(n132), 
        .ZN(n136) );
  AOI21D0HPBWP U165 ( .A1(v5), .A2(n137), .B(n136), .ZN(n138) );
  OAI222D0HPBWP U166 ( .A1(n142), .A2(n143), .B1(n141), .B2(n140), .C1(n139), 
        .C2(n138), .ZN(DFF_4_mux_out) );
  OR2D0HPBWP U167 ( .A1(seg_sel), .A2(n143), .Z(en_seg1) );
endmodule

