/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : V-2023.12-SP4
// Date      : Thu Oct 29 12:31:53 2026
/////////////////////////////////////////////////////////////


module s1423_dual_3seg ( clk, rst_n, scan_in, scan_en, seg_sel, scan_test_en, 
        scan_out, G0, G1, G2, G3, G4, G5, G6, G7, G8, G9, G10, G11, G12, G13, 
        G14, G15, G16, G726, G729, G702, G727, G701BF );
  input [1:0] seg_sel;
  input clk, rst_n, scan_in, scan_en, scan_test_en, G0, G1, G2, G3, G4, G5, G6,
         G7, G8, G9, G10, G11, G12, G13, G14, G15, G16;
  output scan_out, G726, G729, G702, G727, G701BF;
  wire   n523, en_seg1, en_seg2, gclk_seg0, gclk_seg1, gclk_seg2, G93,
         DFF_0_mux_out, DFF_73_mux_out, DFF_72_mux_out, DFF_71_mux_out,
         DFF_70_mux_out, DFF_69_mux_out, DFF_68_mux_out, DFF_67_mux_out,
         DFF_66_mux_out, DFF_65_mux_out, DFF_64_mux_out, DFF_63_mux_out,
         DFF_62_mux_out, DFF_61_mux_out, DFF_60_mux_out, DFF_59_mux_out,
         DFF_58_mux_out, DFF_57_mux_out, DFF_56_mux_out, DFF_55_mux_out,
         DFF_54_mux_out, DFF_53_mux_out, DFF_52_mux_out, DFF_51_mux_out,
         DFF_50_mux_out, DFF_49_mux_out, DFF_48_mux_out, DFF_47_mux_out,
         DFF_46_mux_out, DFF_45_mux_out, DFF_44_mux_out, DFF_43_mux_out,
         DFF_42_mux_out, DFF_41_mux_out, DFF_40_mux_out, DFF_39_mux_out,
         DFF_38_mux_out, DFF_37_mux_out, DFF_36_mux_out, DFF_35_mux_out,
         DFF_34_mux_out, DFF_33_mux_out, DFF_32_mux_out, DFF_31_mux_out,
         DFF_30_mux_out, DFF_29_mux_out, DFF_28_mux_out, DFF_27_mux_out,
         DFF_26_mux_out, DFF_25_mux_out, DFF_24_mux_out, DFF_23_mux_out,
         DFF_22_mux_out, DFF_21_mux_out, DFF_20_mux_out, DFF_19_mux_out,
         DFF_18_mux_out, DFF_17_mux_out, DFF_16_mux_out, DFF_15_mux_out,
         DFF_14_mux_out, DFF_13_mux_out, DFF_12_mux_out, DFF_11_mux_out,
         DFF_10_mux_out, DFF_9_mux_out, DFF_8_mux_out, DFF_7_mux_out,
         DFF_6_mux_out, DFF_5_mux_out, DFF_4_mux_out, DFF_3_mux_out,
         DFF_2_mux_out, DFF_1_mux_out, n283, n284, n285, n287, n291, n293,
         n294, n295, n296, n297, n298, n299, n300, n301, n302, n303, n304,
         n305, n306, n307, n308, n309, n310, n311, n312, n313, n314, n315,
         n316, n317, n318, n319, n320, n321, n322, n323, n324, n325, n326,
         n327, n328, n329, n330, n331, n332, n333, n334, n335, n336, n337,
         n338, n339, n340, n341, n342, n343, n344, n345, n346, n347, n348,
         n349, n350, n351, n352, n353, n354, n355, n356, n357, n358, n359,
         n360, n361, n362, n363, n364, n365, n366, n367, n368, n369, n370,
         n371, n372, n373, n374, n375, n376, n377, n378, n379, n380, n381,
         n382, n383, n384, n385, n386, n387, n388, n389, n390, n391, n392,
         n393, n394, n395, n396, n397, n398, n399, n400, n401, n402, n403,
         n404, n405, n406, n407, n408, n409, n410, n411, n412, n413, n414,
         n415, n416, n417, n418, n419, n420, n421, n422, n423, n424, n425,
         n426, n427, n428, n429, n430, n431, n432, n433, n434, n435, n436,
         n437, n438, n439, n440, n441, n442, n443, n444, n445, n446, n447,
         n448, n449, n450, n451, n452, n453, n454, n455, n456, n457, n458,
         n459, n460, n461, n462, n463, n464, n465, n466, n467, n468, n469,
         n470, n471, n472, n473, n474, n475, n476, n477, n478, n479, n480,
         n481, n482, n483, n484, n485, n486, n487, n488, n489, n490, n491,
         n492, n493, n494, n495, n496, n497, n498, n499, n500, n501, n502,
         n503, n504, n505, n506, n507, n508, n509, n510, n511, n512, n513,
         n514, n515, n516, n517, n518, n519, n520, n521, n522;
  wire   [72:0] scan_chain;

  CKLNQD1HPBWP icg0 ( .CP(clk), .E(1'b1), .TE(scan_test_en), .Q(gclk_seg0) );
  CKLNQD1HPBWP icg1 ( .CP(clk), .E(en_seg1), .TE(scan_test_en), .Q(gclk_seg1)
         );
  CKLNQD1HPBWP icg2 ( .CP(clk), .E(en_seg2), .TE(scan_test_en), .Q(gclk_seg2)
         );
  DFCNQD1HPBWP DFF_1_q_core_reg ( .D(DFF_1_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[1]) );
  DFCNQD1HPBWP DFF_2_q_core_reg ( .D(DFF_2_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[2]) );
  DFCNQD1HPBWP DFF_3_q_core_reg ( .D(DFF_3_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[3]) );
  DFCNQD1HPBWP DFF_4_q_core_reg ( .D(DFF_4_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[4]) );
  DFCNQD1HPBWP DFF_5_q_core_reg ( .D(DFF_5_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[5]) );
  DFCNQD1HPBWP DFF_6_q_core_reg ( .D(DFF_6_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[6]) );
  DFCNQD1HPBWP DFF_7_q_core_reg ( .D(DFF_7_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[7]) );
  DFCNQD1HPBWP DFF_8_q_core_reg ( .D(DFF_8_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[8]) );
  DFCNQD1HPBWP DFF_9_q_core_reg ( .D(DFF_9_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[9]) );
  DFCNQD1HPBWP DFF_10_q_core_reg ( .D(DFF_10_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[10]) );
  DFCNQD1HPBWP DFF_11_q_core_reg ( .D(DFF_11_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[11]) );
  DFCNQD1HPBWP DFF_12_q_core_reg ( .D(DFF_12_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[12]) );
  DFCNQD1HPBWP DFF_13_q_core_reg ( .D(DFF_13_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[13]) );
  DFCNQD1HPBWP DFF_14_q_core_reg ( .D(DFF_14_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[14]) );
  DFCNQD1HPBWP DFF_15_q_core_reg ( .D(DFF_15_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[15]) );
  DFCNQD1HPBWP DFF_16_q_core_reg ( .D(DFF_16_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[16]) );
  DFCNQD1HPBWP DFF_17_q_core_reg ( .D(DFF_17_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[17]) );
  DFCNQD1HPBWP DFF_18_q_core_reg ( .D(DFF_18_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[18]) );
  DFCNQD1HPBWP DFF_19_q_core_reg ( .D(DFF_19_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[19]) );
  DFCNQD1HPBWP DFF_20_q_core_reg ( .D(DFF_20_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[20]) );
  DFCNQD1HPBWP DFF_21_q_core_reg ( .D(DFF_21_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[21]) );
  DFCNQD1HPBWP DFF_22_q_core_reg ( .D(DFF_22_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[22]) );
  DFCNQD1HPBWP DFF_23_q_core_reg ( .D(DFF_23_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[23]) );
  DFCNQD1HPBWP DFF_24_q_core_reg ( .D(DFF_24_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[24]) );
  DFCNQD1HPBWP DFF_25_q_core_reg ( .D(DFF_25_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[25]) );
  DFCNQD1HPBWP DFF_26_q_core_reg ( .D(DFF_26_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[26]) );
  DFCNQD1HPBWP DFF_27_q_core_reg ( .D(DFF_27_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[27]) );
  DFCNQD1HPBWP DFF_28_q_core_reg ( .D(DFF_28_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[28]) );
  DFCNQD1HPBWP DFF_0_q_core_reg ( .D(DFF_0_mux_out), .CP(gclk_seg0), .CDN(
        rst_n), .Q(scan_chain[0]) );
  DFCNQD1HPBWP DFF_29_q_core_reg ( .D(DFF_29_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[29]) );
  DFCNQD1HPBWP DFF_30_q_core_reg ( .D(DFF_30_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[30]) );
  DFCNQD1HPBWP DFF_31_q_core_reg ( .D(DFF_31_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[31]) );
  DFCNQD1HPBWP DFF_32_q_core_reg ( .D(DFF_32_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[32]) );
  DFCNQD1HPBWP DFF_33_q_core_reg ( .D(DFF_33_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[33]) );
  DFCNQD1HPBWP DFF_34_q_core_reg ( .D(DFF_34_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[34]) );
  DFCNQD1HPBWP DFF_35_q_core_reg ( .D(DFF_35_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[35]) );
  DFCNQD1HPBWP DFF_36_q_core_reg ( .D(DFF_36_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[36]) );
  DFCNQD1HPBWP DFF_37_q_core_reg ( .D(DFF_37_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[37]) );
  DFCNQD1HPBWP DFF_38_q_core_reg ( .D(DFF_38_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[38]) );
  DFCNQD1HPBWP DFF_39_q_core_reg ( .D(DFF_39_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[39]) );
  DFCNQD1HPBWP DFF_40_q_core_reg ( .D(DFF_40_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[40]) );
  DFCNQD1HPBWP DFF_41_q_core_reg ( .D(DFF_41_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[41]) );
  DFCNQD1HPBWP DFF_42_q_core_reg ( .D(DFF_42_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[42]) );
  DFCNQD1HPBWP DFF_43_q_core_reg ( .D(DFF_43_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[43]) );
  DFCNQD1HPBWP DFF_44_q_core_reg ( .D(DFF_44_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[44]) );
  DFCNQD1HPBWP DFF_45_q_core_reg ( .D(DFF_45_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[45]) );
  DFCNQD1HPBWP DFF_46_q_core_reg ( .D(DFF_46_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[46]) );
  DFCNQD1HPBWP DFF_47_q_core_reg ( .D(DFF_47_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[47]) );
  DFCNQD1HPBWP DFF_48_q_core_reg ( .D(DFF_48_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[48]) );
  DFCNQD1HPBWP DFF_49_q_core_reg ( .D(DFF_49_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[49]) );
  DFCNQD1HPBWP DFF_50_q_core_reg ( .D(DFF_50_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[50]) );
  DFCNQD1HPBWP DFF_51_q_core_reg ( .D(DFF_51_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[51]) );
  DFCNQD1HPBWP DFF_52_q_core_reg ( .D(DFF_52_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[52]) );
  DFCNQD1HPBWP DFF_53_q_core_reg ( .D(DFF_53_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[53]) );
  DFCNQD1HPBWP DFF_54_q_core_reg ( .D(DFF_54_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[54]) );
  DFCNQD1HPBWP DFF_55_q_core_reg ( .D(DFF_55_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[55]) );
  DFCNQD1HPBWP DFF_56_q_core_reg ( .D(DFF_56_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[56]) );
  DFCNQD1HPBWP DFF_57_q_core_reg ( .D(DFF_57_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[57]) );
  DFCNQD1HPBWP DFF_58_q_core_reg ( .D(DFF_58_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[58]) );
  DFCNQD1HPBWP DFF_59_q_core_reg ( .D(DFF_59_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[59]) );
  DFCNQD1HPBWP DFF_60_q_core_reg ( .D(DFF_60_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[60]) );
  DFCNQD1HPBWP DFF_61_q_core_reg ( .D(DFF_61_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[61]) );
  DFCNQD1HPBWP DFF_62_q_core_reg ( .D(DFF_62_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[62]) );
  DFCNQD1HPBWP DFF_63_q_core_reg ( .D(DFF_63_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[63]) );
  DFCNQD1HPBWP DFF_65_q_core_reg ( .D(DFF_65_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[65]) );
  DFCNQD1HPBWP DFF_66_q_core_reg ( .D(DFF_66_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[66]) );
  DFCNQD1HPBWP DFF_67_q_core_reg ( .D(DFF_67_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[67]) );
  DFCNQD1HPBWP DFF_68_q_core_reg ( .D(DFF_68_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[68]) );
  DFCNQD1HPBWP DFF_70_q_core_reg ( .D(DFF_70_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[70]) );
  DFCNQD1HPBWP DFF_71_q_core_reg ( .D(DFF_71_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[71]) );
  DFCNQD1HPBWP DFF_72_q_core_reg ( .D(DFF_72_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[72]) );
  DFCNQD1HPBWP DFF_73_q_core_reg ( .D(DFF_73_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(n523) );
  DFCNQD1HPBWP DFF_69_q_core_reg ( .D(DFF_69_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[69]) );
  DFCND1HPBWP DFF_64_q_core_reg ( .D(DFF_64_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .QN(n522) );
  AO21D0HPBWP U363 ( .A1(G14), .A2(n327), .B(n454), .Z(n283) );
  CKND2D0HPBWP U364 ( .A1(scan_out), .A2(n510), .ZN(n284) );
  AO21D0HPBWP U365 ( .A1(n313), .A2(scan_chain[66]), .B(n312), .Z(n285) );
  INVD12HPBWP U366 ( .I(n284), .ZN(G729) );
  INVD0HPBWP U367 ( .I(G93), .ZN(n287) );
  INVD12HPBWP U368 ( .I(n287), .ZN(G726) );
  INVD12HPBWP U369 ( .I(n283), .ZN(G727) );
  INVD12HPBWP U370 ( .I(n285), .ZN(G702) );
  INVD0HPBWP U371 ( .I(n523), .ZN(n291) );
  INVD12HPBWP U372 ( .I(n291), .ZN(scan_out) );
  INVD12HPBWP U373 ( .I(G15), .ZN(G701BF) );
  INVD0HPBWP U374 ( .I(scan_chain[51]), .ZN(n421) );
  INVD0HPBWP U375 ( .I(scan_chain[47]), .ZN(n472) );
  INVD0HPBWP U376 ( .I(scan_chain[50]), .ZN(n343) );
  INVD0HPBWP U377 ( .I(scan_chain[46]), .ZN(n466) );
  INVD0HPBWP U378 ( .I(scan_chain[45]), .ZN(n463) );
  CKND1HPBWP U379 ( .I(scan_en), .ZN(n510) );
  CKND2D0HPBWP U380 ( .A1(scan_chain[48]), .A2(n510), .ZN(n469) );
  OAI31D0HPBWP U381 ( .A1(scan_chain[51]), .A2(scan_chain[50]), .A3(
        scan_chain[49]), .B(n510), .ZN(n294) );
  AOI22D0HPBWP U382 ( .A1(scan_chain[49]), .A2(n463), .B1(n294), .B2(n469), 
        .ZN(n293) );
  OAI221D0HPBWP U383 ( .A1(n463), .A2(scan_chain[49]), .B1(n469), .B2(n294), 
        .C(n293), .ZN(n295) );
  AOI221D0HPBWP U384 ( .A1(scan_chain[46]), .A2(n343), .B1(n466), .B2(
        scan_chain[50]), .C(n295), .ZN(n296) );
  OAI221D0HPBWP U385 ( .A1(scan_chain[47]), .A2(n421), .B1(n472), .B2(
        scan_chain[51]), .C(n296), .ZN(n327) );
  CKND2D0HPBWP U386 ( .A1(scan_chain[68]), .A2(n510), .ZN(n365) );
  INVD0HPBWP U387 ( .I(n365), .ZN(n454) );
  INVD0HPBWP U388 ( .I(scan_chain[70]), .ZN(n411) );
  INVD0HPBWP U389 ( .I(scan_chain[11]), .ZN(n379) );
  INVD0HPBWP U390 ( .I(scan_chain[9]), .ZN(n378) );
  INVD0HPBWP U391 ( .I(scan_chain[22]), .ZN(n355) );
  INVD0HPBWP U392 ( .I(scan_chain[54]), .ZN(n440) );
  INVD0HPBWP U393 ( .I(scan_chain[42]), .ZN(n322) );
  AOI22D0HPBWP U394 ( .A1(n454), .A2(n322), .B1(G8), .B2(n365), .ZN(n297) );
  MUX2D0HPBWP U395 ( .I0(scan_chain[62]), .I1(scan_chain[63]), .S(n297), .Z(
        n328) );
  CKND2D0HPBWP U396 ( .A1(n454), .A2(n328), .ZN(n302) );
  OAI22D0HPBWP U397 ( .A1(n454), .A2(G2), .B1(n440), .B2(n302), .ZN(n354) );
  INVD0HPBWP U398 ( .I(n302), .ZN(n300) );
  MAOI22D0HPBWP U399 ( .A1(scan_chain[53]), .A2(n300), .B1(n454), .B2(G1), 
        .ZN(n353) );
  INVD0HPBWP U400 ( .I(scan_chain[20]), .ZN(n358) );
  INVD0HPBWP U401 ( .I(scan_chain[52]), .ZN(n428) );
  OAI22D0HPBWP U402 ( .A1(n454), .A2(G0), .B1(n428), .B2(n302), .ZN(n359) );
  NR2D0HPBWP U403 ( .A1(n358), .A2(n359), .ZN(n298) );
  MAOI222D0HPBWP U404 ( .A(scan_chain[21]), .B(n353), .C(n298), .ZN(n299) );
  MAOI222D0HPBWP U405 ( .A(n355), .B(n354), .C(n299), .ZN(n301) );
  MAOI22D0HPBWP U406 ( .A1(scan_chain[55]), .A2(n300), .B1(n454), .B2(G3), 
        .ZN(n362) );
  MAOI222D0HPBWP U407 ( .A(scan_chain[23]), .B(n301), .C(n362), .ZN(n303) );
  INVD0HPBWP U408 ( .I(scan_chain[24]), .ZN(n356) );
  INVD0HPBWP U409 ( .I(scan_chain[56]), .ZN(n442) );
  OAI22D0HPBWP U410 ( .A1(n454), .A2(G4), .B1(n442), .B2(n302), .ZN(n357) );
  MAOI222D0HPBWP U411 ( .A(n303), .B(n356), .C(n357), .ZN(n479) );
  NR2D0HPBWP U412 ( .A1(scan_chain[2]), .A2(n479), .ZN(n478) );
  AN3D0HPBWP U413 ( .A1(n478), .A2(scan_chain[3]), .A3(n510), .Z(n481) );
  CKND2D0HPBWP U414 ( .A1(n481), .A2(scan_chain[4]), .ZN(n483) );
  NR2D0HPBWP U415 ( .A1(n483), .A2(scan_chain[5]), .ZN(n486) );
  CKND2D0HPBWP U416 ( .A1(n486), .A2(scan_chain[6]), .ZN(n485) );
  AOI21D0HPBWP U417 ( .A1(scan_chain[70]), .A2(n485), .B(scan_chain[7]), .ZN(
        n489) );
  ND3D0HPBWP U418 ( .A1(n489), .A2(scan_chain[8]), .A3(n510), .ZN(n488) );
  NR2D0HPBWP U419 ( .A1(n378), .A2(n488), .ZN(n376) );
  CKND2D0HPBWP U420 ( .A1(n376), .A2(scan_chain[10]), .ZN(n380) );
  NR2D0HPBWP U421 ( .A1(n379), .A2(n380), .ZN(n412) );
  INR2D0HPBWP U422 ( .A1(n412), .B1(scan_chain[12]), .ZN(n382) );
  NR2D0HPBWP U423 ( .A1(n411), .A2(n382), .ZN(n386) );
  INVD0HPBWP U424 ( .I(n386), .ZN(n395) );
  INVD0HPBWP U425 ( .I(scan_chain[17]), .ZN(n400) );
  CKND2D0HPBWP U426 ( .A1(n395), .A2(n400), .ZN(n398) );
  NR2D0HPBWP U427 ( .A1(n398), .A2(scan_chain[18]), .ZN(n492) );
  ND3D0HPBWP U428 ( .A1(n492), .A2(scan_chain[19]), .A3(n510), .ZN(n491) );
  INVD0HPBWP U429 ( .I(n491), .ZN(n313) );
  CKND2D0HPBWP U430 ( .A1(scan_chain[39]), .A2(n510), .ZN(n452) );
  INVD0HPBWP U431 ( .I(scan_chain[36]), .ZN(n434) );
  INVD0HPBWP U432 ( .I(scan_chain[16]), .ZN(n408) );
  AOI21D0HPBWP U433 ( .A1(scan_chain[69]), .A2(n491), .B(scan_chain[14]), .ZN(
        n495) );
  CKND2D0HPBWP U434 ( .A1(n495), .A2(scan_chain[15]), .ZN(n494) );
  NR2D0HPBWP U435 ( .A1(n408), .A2(n494), .ZN(n407) );
  INVD0HPBWP U436 ( .I(scan_chain[57]), .ZN(n306) );
  INVD0HPBWP U437 ( .I(scan_chain[55]), .ZN(n443) );
  AOI22D0HPBWP U438 ( .A1(scan_chain[60]), .A2(n443), .B1(scan_chain[59]), 
        .B2(n440), .ZN(n304) );
  OAI221D0HPBWP U439 ( .A1(n443), .A2(scan_chain[60]), .B1(n440), .B2(
        scan_chain[59]), .C(n304), .ZN(n305) );
  AOI221D0HPBWP U440 ( .A1(scan_chain[52]), .A2(n306), .B1(n428), .B2(
        scan_chain[57]), .C(n305), .ZN(n310) );
  INVD0HPBWP U441 ( .I(scan_chain[53]), .ZN(n436) );
  NR4D0HPBWP U442 ( .A1(scan_chain[58]), .A2(scan_chain[57]), .A3(
        scan_chain[59]), .A4(scan_chain[60]), .ZN(n308) );
  OAI22D0HPBWP U443 ( .A1(n436), .A2(scan_chain[58]), .B1(n442), .B2(n308), 
        .ZN(n307) );
  AOI221D0HPBWP U444 ( .A1(n436), .A2(scan_chain[58]), .B1(n308), .B2(n442), 
        .C(n307), .ZN(n309) );
  CKND2D0HPBWP U445 ( .A1(n310), .A2(n309), .ZN(n417) );
  NR2D0HPBWP U446 ( .A1(n417), .A2(scan_chain[61]), .ZN(n364) );
  INVD0HPBWP U447 ( .I(scan_chain[44]), .ZN(n460) );
  AOI31D0HPBWP U448 ( .A1(n364), .A2(G16), .A3(n460), .B(n365), .ZN(n324) );
  INVD0HPBWP U449 ( .I(n324), .ZN(n413) );
  MUX2ND0HPBWP U450 ( .I0(n407), .I1(n395), .S(n413), .ZN(n424) );
  NR2D0HPBWP U451 ( .A1(n434), .A2(n424), .ZN(n432) );
  CKND2D0HPBWP U452 ( .A1(n432), .A2(scan_chain[37]), .ZN(n457) );
  CKND2D0HPBWP U453 ( .A1(scan_chain[69]), .A2(n457), .ZN(n448) );
  CKND2D0HPBWP U454 ( .A1(scan_chain[31]), .A2(n448), .ZN(n519) );
  NR2D0HPBWP U455 ( .A1(n452), .A2(n519), .ZN(n446) );
  CKND2D0HPBWP U456 ( .A1(n446), .A2(scan_chain[40]), .ZN(n455) );
  INVD0HPBWP U457 ( .I(n455), .ZN(n507) );
  AOI22D0HPBWP U458 ( .A1(n382), .A2(scan_chain[65]), .B1(n507), .B2(
        scan_chain[67]), .ZN(n311) );
  OAI211D0HPBWP U459 ( .A1(scan_chain[72]), .A2(n485), .B(n311), .C(n365), 
        .ZN(n312) );
  INVD0HPBWP U460 ( .I(scan_chain[71]), .ZN(n473) );
  NR2D0HPBWP U461 ( .A1(n473), .A2(scan_en), .ZN(G93) );
  INVD0HPBWP U462 ( .I(scan_chain[67]), .ZN(n316) );
  CKND2D0HPBWP U463 ( .A1(G14), .A2(n510), .ZN(n515) );
  NR2D0HPBWP U464 ( .A1(n515), .A2(G11), .ZN(n505) );
  INVD0HPBWP U465 ( .I(n505), .ZN(n477) );
  INVD0HPBWP U466 ( .I(n515), .ZN(n506) );
  CKND2D0HPBWP U467 ( .A1(n506), .A2(G11), .ZN(n475) );
  CKND2D0HPBWP U468 ( .A1(n510), .A2(n475), .ZN(n504) );
  MOAI22D0HPBWP U469 ( .A1(n316), .A2(n477), .B1(scan_chain[66]), .B2(n504), 
        .ZN(DFF_67_mux_out) );
  INVD0HPBWP U470 ( .I(scan_chain[12]), .ZN(n384) );
  OAI22D0HPBWP U471 ( .A1(scan_chain[13]), .A2(n515), .B1(n510), .B2(n384), 
        .ZN(DFF_13_mux_out) );
  INVD0HPBWP U472 ( .I(scan_chain[69]), .ZN(n456) );
  IOA21D0HPBWP U473 ( .A1(G14), .A2(G13), .B(n510), .ZN(n320) );
  INVD0HPBWP U474 ( .I(G10), .ZN(n318) );
  NR2D0HPBWP U475 ( .A1(n522), .A2(scan_en), .ZN(n317) );
  OAI221D0HPBWP U476 ( .A1(G10), .A2(scan_chain[70]), .B1(n318), .B2(
        scan_chain[69]), .C(n317), .ZN(n314) );
  OAI211D0HPBWP U477 ( .A1(n456), .A2(n510), .B(n320), .C(n314), .ZN(
        DFF_70_mux_out) );
  OAI21D0HPBWP U478 ( .A1(n454), .A2(G10), .B(n317), .ZN(n315) );
  OAI211D0HPBWP U479 ( .A1(n316), .A2(n510), .B(n320), .C(n315), .ZN(
        DFF_68_mux_out) );
  INVD0HPBWP U480 ( .I(scan_chain[68]), .ZN(n410) );
  OAI221D0HPBWP U481 ( .A1(G10), .A2(scan_chain[69]), .B1(n318), .B2(n454), 
        .C(n317), .ZN(n319) );
  OAI211D0HPBWP U482 ( .A1(n410), .A2(n510), .B(n320), .C(n319), .ZN(
        DFF_69_mux_out) );
  INVD0HPBWP U483 ( .I(n327), .ZN(n331) );
  NR2D0HPBWP U484 ( .A1(n331), .A2(scan_chain[43]), .ZN(n321) );
  OAI22D0HPBWP U485 ( .A1(n321), .A2(n515), .B1(n510), .B2(n322), .ZN(
        DFF_43_mux_out) );
  CKND2D0HPBWP U486 ( .A1(n506), .A2(n327), .ZN(n471) );
  INVD0HPBWP U487 ( .I(G14), .ZN(n511) );
  OAI21D0HPBWP U488 ( .A1(n511), .A2(n327), .B(n510), .ZN(n323) );
  MOAI22D0HPBWP U489 ( .A1(n471), .A2(n322), .B1(scan_chain[41]), .B2(n323), 
        .ZN(DFF_42_mux_out) );
  MOAI22D0HPBWP U490 ( .A1(n471), .A2(n460), .B1(scan_chain[43]), .B2(n323), 
        .ZN(DFF_44_mux_out) );
  CKND2D0HPBWP U491 ( .A1(n324), .A2(n408), .ZN(n415) );
  AOI221D0HPBWP U492 ( .A1(scan_chain[70]), .A2(n384), .B1(n411), .B2(
        scan_chain[13]), .C(n324), .ZN(n325) );
  INR2D0HPBWP U493 ( .A1(n415), .B1(n325), .ZN(n418) );
  NR2D0HPBWP U494 ( .A1(n418), .A2(scan_chain[41]), .ZN(n326) );
  MOAI22D0HPBWP U495 ( .A1(n326), .A2(n515), .B1(scan_en), .B2(scan_chain[40]), 
        .ZN(DFF_41_mux_out) );
  AOI221D0HPBWP U496 ( .A1(n327), .A2(G14), .B1(n456), .B2(G14), .C(scan_en), 
        .ZN(n334) );
  AOI21D0HPBWP U497 ( .A1(n331), .A2(scan_chain[69]), .B(n515), .ZN(n335) );
  AO222D0HPBWP U498 ( .A1(n334), .A2(G8), .B1(scan_chain[58]), .B2(scan_en), 
        .C1(scan_chain[59]), .C2(n335), .Z(DFF_59_mux_out) );
  INVD0HPBWP U499 ( .I(scan_chain[72]), .ZN(n474) );
  ND4D0HPBWP U500 ( .A1(n506), .A2(scan_chain[61]), .A3(n418), .A4(n328), .ZN(
        n329) );
  OAI21D0HPBWP U501 ( .A1(n474), .A2(n510), .B(n329), .ZN(DFF_73_mux_out) );
  OA32D0HPBWP U502 ( .A1(scan_en), .A2(scan_chain[68]), .A3(G7), .B1(n471), 
        .B2(n410), .Z(n347) );
  ND4D0HPBWP U503 ( .A1(scan_chain[28]), .A2(scan_chain[27]), .A3(
        scan_chain[26]), .A4(scan_chain[25]), .ZN(n502) );
  AO221D0HPBWP U504 ( .A1(G15), .A2(scan_chain[0]), .B1(G701BF), .B2(
        scan_chain[1]), .C(n502), .Z(n349) );
  NR2D0HPBWP U505 ( .A1(n349), .A2(n358), .ZN(n348) );
  CKND2D0HPBWP U506 ( .A1(scan_chain[21]), .A2(n348), .ZN(n345) );
  NR2D0HPBWP U507 ( .A1(n345), .A2(n355), .ZN(n344) );
  CKND2D0HPBWP U508 ( .A1(scan_chain[23]), .A2(n344), .ZN(n336) );
  MUX2ND0HPBWP U509 ( .I0(n356), .I1(scan_chain[24]), .S(n336), .ZN(n330) );
  MOAI22D0HPBWP U510 ( .A1(n347), .A2(n330), .B1(scan_en), .B2(scan_chain[23]), 
        .ZN(DFF_24_mux_out) );
  AOI21D0HPBWP U511 ( .A1(n331), .A2(n454), .B(n511), .ZN(n341) );
  NR2D0HPBWP U512 ( .A1(n341), .A2(scan_chain[41]), .ZN(n340) );
  INR2D0HPBWP U513 ( .A1(scan_chain[41]), .B1(n341), .ZN(n339) );
  AOI222D0HPBWP U514 ( .A1(scan_chain[50]), .A2(n341), .B1(G1), .B2(n340), 
        .C1(G4), .C2(n339), .ZN(n332) );
  MAOI22D0HPBWP U515 ( .A1(n332), .A2(n510), .B1(n510), .B2(scan_chain[49]), 
        .ZN(DFF_50_mux_out) );
  AOI222D0HPBWP U516 ( .A1(scan_chain[49]), .A2(n341), .B1(G0), .B2(n340), 
        .C1(G3), .C2(n339), .ZN(n333) );
  MAOI22D0HPBWP U517 ( .A1(n333), .A2(n510), .B1(n510), .B2(scan_chain[48]), 
        .ZN(DFF_49_mux_out) );
  AO222D0HPBWP U518 ( .A1(scan_en), .A2(scan_chain[62]), .B1(scan_chain[63]), 
        .B2(n335), .C1(G11), .C2(n334), .Z(DFF_63_mux_out) );
  AO222D0HPBWP U519 ( .A1(n335), .A2(scan_chain[58]), .B1(scan_chain[57]), 
        .B2(scan_en), .C1(n334), .C2(G7), .Z(DFF_58_mux_out) );
  AO222D0HPBWP U520 ( .A1(n335), .A2(scan_chain[60]), .B1(scan_chain[59]), 
        .B2(scan_en), .C1(n334), .C2(G9), .Z(DFF_60_mux_out) );
  AO222D0HPBWP U521 ( .A1(scan_en), .A2(scan_chain[61]), .B1(scan_chain[62]), 
        .B2(n335), .C1(n334), .C2(G10), .Z(DFF_62_mux_out) );
  AO222D0HPBWP U522 ( .A1(n335), .A2(scan_chain[57]), .B1(scan_chain[56]), 
        .B2(scan_en), .C1(n334), .C2(G6), .Z(DFF_57_mux_out) );
  OAI21D0HPBWP U523 ( .A1(scan_chain[23]), .A2(n344), .B(n336), .ZN(n337) );
  OAI22D0HPBWP U524 ( .A1(n347), .A2(n337), .B1(n510), .B2(n355), .ZN(
        DFF_23_mux_out) );
  OAI21D0HPBWP U525 ( .A1(scan_chain[21]), .A2(n348), .B(n345), .ZN(n338) );
  OAI22D0HPBWP U526 ( .A1(n347), .A2(n338), .B1(n510), .B2(n358), .ZN(
        DFF_21_mux_out) );
  AOI222D0HPBWP U527 ( .A1(scan_chain[51]), .A2(n341), .B1(G2), .B2(n340), 
        .C1(G5), .C2(n339), .ZN(n342) );
  AOI22D0HPBWP U528 ( .A1(scan_en), .A2(n343), .B1(n342), .B2(n510), .ZN(
        DFF_51_mux_out) );
  AOI211D0HPBWP U529 ( .A1(n355), .A2(n345), .B(n344), .C(n347), .ZN(n346) );
  AO21D0HPBWP U530 ( .A1(scan_chain[21]), .A2(scan_en), .B(n346), .Z(
        DFF_22_mux_out) );
  AOI211D0HPBWP U531 ( .A1(n358), .A2(n349), .B(n348), .C(n347), .ZN(n350) );
  AO21D0HPBWP U532 ( .A1(scan_chain[19]), .A2(scan_en), .B(n350), .Z(
        DFF_20_mux_out) );
  OAI21D0HPBWP U533 ( .A1(n478), .A2(scan_chain[3]), .B(n506), .ZN(n351) );
  MOAI22D0HPBWP U534 ( .A1(n481), .A2(n351), .B1(scan_en), .B2(scan_chain[2]), 
        .ZN(DFF_3_mux_out) );
  AOI22D0HPBWP U535 ( .A1(scan_chain[69]), .A2(scan_chain[40]), .B1(
        scan_chain[37]), .B2(n456), .ZN(n352) );
  INVD0HPBWP U536 ( .I(scan_chain[13]), .ZN(n406) );
  AOI221D0HPBWP U537 ( .A1(n454), .A2(n352), .B1(n365), .B2(n406), .C(n515), 
        .ZN(n370) );
  INVD0HPBWP U538 ( .I(G5), .ZN(n366) );
  MAOI22D0HPBWP U539 ( .A1(n355), .A2(n354), .B1(scan_chain[21]), .B2(n353), 
        .ZN(n361) );
  AOI22D0HPBWP U540 ( .A1(n359), .A2(n358), .B1(n357), .B2(n356), .ZN(n360) );
  OAI211D0HPBWP U541 ( .A1(scan_chain[23]), .A2(n362), .B(n361), .C(n360), 
        .ZN(n363) );
  OAI221D0HPBWP U542 ( .A1(n454), .A2(n366), .B1(n365), .B2(n364), .C(n363), 
        .ZN(n367) );
  AOI211D0HPBWP U543 ( .A1(n418), .A2(n367), .B(n479), .C(n515), .ZN(n369) );
  OAI21D0HPBWP U544 ( .A1(n454), .A2(G6), .B(n413), .ZN(n368) );
  MUX2ND0HPBWP U545 ( .I0(n370), .I1(n369), .S(n368), .ZN(n371) );
  OAI21D0HPBWP U546 ( .A1(n510), .A2(n411), .B(n371), .ZN(DFF_71_mux_out) );
  INVD0HPBWP U547 ( .I(scan_chain[6]), .ZN(n374) );
  CKND2D0HPBWP U548 ( .A1(n506), .A2(n489), .ZN(n373) );
  ND4D0HPBWP U549 ( .A1(scan_chain[70]), .A2(n506), .A3(scan_chain[7]), .A4(
        n485), .ZN(n372) );
  OAI211D0HPBWP U550 ( .A1(n374), .A2(n510), .B(n373), .C(n372), .ZN(
        DFF_7_mux_out) );
  AOI211D0HPBWP U551 ( .A1(n488), .A2(n378), .B(n376), .C(n515), .ZN(n375) );
  AO21D0HPBWP U552 ( .A1(scan_chain[8]), .A2(scan_en), .B(n375), .Z(
        DFF_9_mux_out) );
  OAI211D0HPBWP U553 ( .A1(n376), .A2(scan_chain[10]), .B(n506), .C(n380), 
        .ZN(n377) );
  OAI21D0HPBWP U554 ( .A1(n378), .A2(n510), .B(n377), .ZN(DFF_10_mux_out) );
  AOI211D0HPBWP U555 ( .A1(n380), .A2(n379), .B(n412), .C(n515), .ZN(n381) );
  AO21D0HPBWP U556 ( .A1(scan_chain[10]), .A2(scan_en), .B(n381), .Z(
        DFF_11_mux_out) );
  AOI22D0HPBWP U557 ( .A1(scan_en), .A2(scan_chain[11]), .B1(n506), .B2(n382), 
        .ZN(n383) );
  OAI31D0HPBWP U558 ( .A1(n412), .A2(n515), .A3(n384), .B(n383), .ZN(
        DFF_12_mux_out) );
  OAI221D0HPBWP U559 ( .A1(n386), .A2(n400), .B1(n395), .B2(scan_chain[17]), 
        .C(n506), .ZN(n385) );
  OAI21D0HPBWP U560 ( .A1(n510), .A2(n408), .B(n385), .ZN(DFF_17_mux_out) );
  INVD0HPBWP U561 ( .I(scan_chain[32]), .ZN(n394) );
  NR2D0HPBWP U562 ( .A1(n394), .A2(n386), .ZN(n391) );
  AOI211D0HPBWP U563 ( .A1(n386), .A2(n394), .B(n391), .C(n515), .ZN(n387) );
  AO21D0HPBWP U564 ( .A1(scan_chain[31]), .A2(scan_en), .B(n387), .Z(
        DFF_32_mux_out) );
  AOI31D0HPBWP U565 ( .A1(scan_chain[32]), .A2(scan_chain[33]), .A3(n395), .B(
        scan_chain[34]), .ZN(n389) );
  CKND2D0HPBWP U566 ( .A1(scan_chain[34]), .A2(n391), .ZN(n388) );
  CKND2D0HPBWP U567 ( .A1(n506), .A2(n388), .ZN(n393) );
  MOAI22D0HPBWP U568 ( .A1(n389), .A2(n393), .B1(scan_en), .B2(scan_chain[33]), 
        .ZN(DFF_34_mux_out) );
  CKND2D0HPBWP U569 ( .A1(n391), .A2(scan_chain[33]), .ZN(n390) );
  OAI21D0HPBWP U570 ( .A1(n391), .A2(scan_chain[33]), .B(n390), .ZN(n392) );
  OAI22D0HPBWP U571 ( .A1(n510), .A2(n394), .B1(n393), .B2(n392), .ZN(
        DFF_33_mux_out) );
  AOI31D0HPBWP U572 ( .A1(scan_chain[34]), .A2(scan_chain[32]), .A3(n395), .B(
        n456), .ZN(n396) );
  NR2D0HPBWP U573 ( .A1(n515), .A2(n396), .ZN(n402) );
  NR2D0HPBWP U574 ( .A1(scan_en), .A2(n402), .ZN(n397) );
  INVD0HPBWP U575 ( .I(scan_chain[27]), .ZN(n499) );
  INVD0HPBWP U576 ( .I(scan_chain[28]), .ZN(n450) );
  CKND2D0HPBWP U577 ( .A1(n506), .A2(n396), .ZN(n401) );
  OAI22D0HPBWP U578 ( .A1(n397), .A2(n499), .B1(n450), .B2(n401), .ZN(
        DFF_28_mux_out) );
  INVD0HPBWP U579 ( .I(scan_chain[26]), .ZN(n498) );
  OAI22D0HPBWP U580 ( .A1(n397), .A2(n498), .B1(n401), .B2(n499), .ZN(
        DFF_27_mux_out) );
  INVD0HPBWP U581 ( .I(scan_chain[25]), .ZN(n497) );
  OAI22D0HPBWP U582 ( .A1(n397), .A2(n497), .B1(n401), .B2(n498), .ZN(
        DFF_26_mux_out) );
  AOI32D0HPBWP U583 ( .A1(scan_chain[18]), .A2(n506), .A3(n398), .B1(n492), 
        .B2(n506), .ZN(n399) );
  OAI21D0HPBWP U584 ( .A1(n510), .A2(n400), .B(n399), .ZN(DFF_18_mux_out) );
  INVD0HPBWP U585 ( .I(n401), .ZN(n403) );
  AO222D0HPBWP U586 ( .A1(scan_en), .A2(scan_chain[24]), .B1(n403), .B2(
        scan_chain[25]), .C1(n402), .C2(G12), .Z(DFF_25_mux_out) );
  CKND2D0HPBWP U587 ( .A1(n506), .A2(n495), .ZN(n405) );
  ND4D0HPBWP U588 ( .A1(scan_chain[69]), .A2(n506), .A3(scan_chain[14]), .A4(
        n491), .ZN(n404) );
  OAI211D0HPBWP U589 ( .A1(n406), .A2(n510), .B(n405), .C(n404), .ZN(
        DFF_14_mux_out) );
  AOI211D0HPBWP U590 ( .A1(n494), .A2(n408), .B(n407), .C(n515), .ZN(n409) );
  AO21D0HPBWP U591 ( .A1(scan_chain[15]), .A2(scan_en), .B(n409), .Z(
        DFF_16_mux_out) );
  OA32D0HPBWP U592 ( .A1(scan_en), .A2(scan_chain[68]), .A3(G9), .B1(n471), 
        .B2(n410), .Z(n445) );
  AOI32D0HPBWP U593 ( .A1(scan_chain[12]), .A2(n413), .A3(n412), .B1(n411), 
        .B2(n413), .ZN(n416) );
  INVD0HPBWP U594 ( .I(n417), .ZN(n414) );
  AOI221D0HPBWP U595 ( .A1(n494), .A2(n416), .B1(n415), .B2(n416), .C(n414), 
        .ZN(n420) );
  AOI221D0HPBWP U596 ( .A1(n418), .A2(scan_chain[61]), .B1(n417), .B2(
        scan_chain[61]), .C(n420), .ZN(n419) );
  MOAI22D0HPBWP U597 ( .A1(n445), .A2(n419), .B1(scan_en), .B2(scan_chain[60]), 
        .ZN(DFF_61_mux_out) );
  CKND2D0HPBWP U598 ( .A1(scan_chain[52]), .A2(n420), .ZN(n426) );
  OAI21D0HPBWP U599 ( .A1(scan_chain[52]), .A2(n420), .B(n426), .ZN(n422) );
  OAI22D0HPBWP U600 ( .A1(n445), .A2(n422), .B1(n510), .B2(n421), .ZN(
        DFF_52_mux_out) );
  NR2D0HPBWP U601 ( .A1(n424), .A2(n515), .ZN(n430) );
  INVD0HPBWP U602 ( .I(scan_chain[35]), .ZN(n423) );
  AOI32D0HPBWP U603 ( .A1(n506), .A2(scan_chain[35]), .A3(n424), .B1(n430), 
        .B2(n423), .ZN(n425) );
  MOAI22D0HPBWP U604 ( .A1(n432), .A2(n425), .B1(scan_en), .B2(scan_chain[34]), 
        .ZN(DFF_35_mux_out) );
  NR2D0HPBWP U605 ( .A1(n426), .A2(n436), .ZN(n435) );
  AO211D0HPBWP U606 ( .A1(n436), .A2(n426), .B(n435), .C(n445), .Z(n427) );
  OAI21D0HPBWP U607 ( .A1(n428), .A2(n510), .B(n427), .ZN(DFF_53_mux_out) );
  INVD0HPBWP U608 ( .I(n432), .ZN(n429) );
  AOI32D0HPBWP U609 ( .A1(n430), .A2(scan_chain[35]), .A3(n429), .B1(scan_en), 
        .B2(scan_chain[35]), .ZN(n431) );
  OAI31D0HPBWP U610 ( .A1(n432), .A2(n434), .A3(n515), .B(n431), .ZN(
        DFF_36_mux_out) );
  OAI211D0HPBWP U611 ( .A1(n432), .A2(scan_chain[37]), .B(n506), .C(n457), 
        .ZN(n433) );
  OAI21D0HPBWP U612 ( .A1(n434), .A2(n510), .B(n433), .ZN(DFF_37_mux_out) );
  CKND2D0HPBWP U613 ( .A1(scan_chain[54]), .A2(n435), .ZN(n438) );
  OAI21D0HPBWP U614 ( .A1(scan_chain[54]), .A2(n435), .B(n438), .ZN(n437) );
  OAI22D0HPBWP U615 ( .A1(n445), .A2(n437), .B1(n510), .B2(n436), .ZN(
        DFF_54_mux_out) );
  NR2D0HPBWP U616 ( .A1(n438), .A2(n443), .ZN(n441) );
  AO211D0HPBWP U617 ( .A1(n443), .A2(n438), .B(n441), .C(n445), .Z(n439) );
  OAI21D0HPBWP U618 ( .A1(n440), .A2(n510), .B(n439), .ZN(DFF_55_mux_out) );
  MUX2ND0HPBWP U619 ( .I0(scan_chain[56]), .I1(n442), .S(n441), .ZN(n444) );
  OAI22D0HPBWP U620 ( .A1(n445), .A2(n444), .B1(n510), .B2(n443), .ZN(
        DFF_56_mux_out) );
  NR2D0HPBWP U621 ( .A1(n515), .A2(n446), .ZN(n509) );
  INVD0HPBWP U622 ( .I(n509), .ZN(n453) );
  INVD0HPBWP U623 ( .I(n519), .ZN(n512) );
  MUX2ND0HPBWP U624 ( .I0(n512), .I1(n519), .S(scan_chain[38]), .ZN(n447) );
  MOAI22D0HPBWP U625 ( .A1(n453), .A2(n447), .B1(scan_en), .B2(scan_chain[37]), 
        .ZN(DFF_38_mux_out) );
  NR2D0HPBWP U626 ( .A1(n515), .A2(n512), .ZN(n514) );
  CKND2D0HPBWP U627 ( .A1(scan_chain[29]), .A2(n448), .ZN(n516) );
  OAI211D0HPBWP U628 ( .A1(scan_chain[29]), .A2(n448), .B(n514), .C(n516), 
        .ZN(n449) );
  OAI21D0HPBWP U629 ( .A1(n510), .A2(n450), .B(n449), .ZN(DFF_29_mux_out) );
  AOI32D0HPBWP U630 ( .A1(n512), .A2(scan_chain[38]), .A3(n509), .B1(scan_en), 
        .B2(scan_chain[38]), .ZN(n451) );
  OAI21D0HPBWP U631 ( .A1(n453), .A2(n452), .B(n451), .ZN(DFF_39_mux_out) );
  OAI221D0HPBWP U632 ( .A1(scan_chain[69]), .A2(n457), .B1(n456), .B2(n455), 
        .C(n454), .ZN(n458) );
  CKND2D0HPBWP U633 ( .A1(scan_chain[45]), .A2(n458), .ZN(n461) );
  OAI21D0HPBWP U634 ( .A1(scan_chain[45]), .A2(n458), .B(n461), .ZN(n459) );
  OAI22D0HPBWP U635 ( .A1(n510), .A2(n460), .B1(n471), .B2(n459), .ZN(
        DFF_45_mux_out) );
  NR2D0HPBWP U636 ( .A1(n461), .A2(n466), .ZN(n464) );
  AO211D0HPBWP U637 ( .A1(n466), .A2(n461), .B(n464), .C(n471), .Z(n462) );
  OAI21D0HPBWP U638 ( .A1(n463), .A2(n510), .B(n462), .ZN(DFF_46_mux_out) );
  CKND2D0HPBWP U639 ( .A1(scan_chain[47]), .A2(n464), .ZN(n467) );
  OAI21D0HPBWP U640 ( .A1(scan_chain[47]), .A2(n464), .B(n467), .ZN(n465) );
  OAI22D0HPBWP U641 ( .A1(n510), .A2(n466), .B1(n471), .B2(n465), .ZN(
        DFF_47_mux_out) );
  INVD0HPBWP U642 ( .I(n469), .ZN(n468) );
  MUX2ND0HPBWP U643 ( .I0(n469), .I1(n468), .S(n467), .ZN(n470) );
  OAI22D0HPBWP U644 ( .A1(n510), .A2(n472), .B1(n471), .B2(n470), .ZN(
        DFF_48_mux_out) );
  OAI222D0HPBWP U645 ( .A1(n477), .A2(n474), .B1(n475), .B2(scan_chain[67]), 
        .C1(n510), .C2(n473), .ZN(DFF_72_mux_out) );
  INVD0HPBWP U646 ( .I(scan_chain[65]), .ZN(n476) );
  OAI222D0HPBWP U647 ( .A1(n477), .A2(n476), .B1(n475), .B2(scan_chain[72]), 
        .C1(n510), .C2(n522), .ZN(DFF_65_mux_out) );
  OR2D0HPBWP U648 ( .A1(seg_sel[1]), .A2(n510), .Z(en_seg2) );
  OR2D0HPBWP U649 ( .A1(seg_sel[0]), .A2(en_seg2), .Z(en_seg1) );
  AOI32D0HPBWP U650 ( .A1(scan_chain[2]), .A2(n506), .A3(n479), .B1(n478), 
        .B2(n506), .ZN(n480) );
  IOA21D0HPBWP U651 ( .A1(scan_en), .A2(scan_chain[1]), .B(n480), .ZN(
        DFF_2_mux_out) );
  OAI211D0HPBWP U652 ( .A1(n481), .A2(scan_chain[4]), .B(n506), .C(n483), .ZN(
        n482) );
  IOA21D0HPBWP U653 ( .A1(scan_chain[3]), .A2(scan_en), .B(n482), .ZN(
        DFF_4_mux_out) );
  AOI32D0HPBWP U654 ( .A1(scan_chain[5]), .A2(n506), .A3(n483), .B1(n486), 
        .B2(n506), .ZN(n484) );
  IOA21D0HPBWP U655 ( .A1(scan_en), .A2(scan_chain[4]), .B(n484), .ZN(
        DFF_5_mux_out) );
  OAI211D0HPBWP U656 ( .A1(n486), .A2(scan_chain[6]), .B(n506), .C(n485), .ZN(
        n487) );
  IOA21D0HPBWP U657 ( .A1(scan_chain[5]), .A2(scan_en), .B(n487), .ZN(
        DFF_6_mux_out) );
  OAI211D0HPBWP U658 ( .A1(n489), .A2(scan_chain[8]), .B(n506), .C(n488), .ZN(
        n490) );
  IOA21D0HPBWP U659 ( .A1(scan_chain[7]), .A2(scan_en), .B(n490), .ZN(
        DFF_8_mux_out) );
  OAI211D0HPBWP U660 ( .A1(n492), .A2(scan_chain[19]), .B(n506), .C(n491), 
        .ZN(n493) );
  IOA21D0HPBWP U661 ( .A1(scan_chain[18]), .A2(scan_en), .B(n493), .ZN(
        DFF_19_mux_out) );
  OAI211D0HPBWP U662 ( .A1(n495), .A2(scan_chain[15]), .B(n506), .C(n494), 
        .ZN(n496) );
  IOA21D0HPBWP U663 ( .A1(scan_chain[14]), .A2(scan_en), .B(n496), .ZN(
        DFF_15_mux_out) );
  ND4D0HPBWP U664 ( .A1(n499), .A2(n498), .A3(n497), .A4(G701BF), .ZN(n500) );
  OAI21D0HPBWP U665 ( .A1(scan_chain[28]), .A2(n500), .B(scan_chain[0]), .ZN(
        n501) );
  OAI21D0HPBWP U666 ( .A1(G15), .A2(n502), .B(n501), .ZN(n503) );
  MUX2D0HPBWP U667 ( .I0(scan_in), .I1(n503), .S(n510), .Z(DFF_0_mux_out) );
  AO22D0HPBWP U668 ( .A1(scan_chain[66]), .A2(n505), .B1(scan_chain[65]), .B2(
        n504), .Z(DFF_66_mux_out) );
  AO22D0HPBWP U669 ( .A1(scan_en), .A2(scan_chain[63]), .B1(n506), .B2(G13), 
        .Z(DFF_64_mux_out) );
  OAI31D0HPBWP U670 ( .A1(n507), .A2(n511), .A3(n519), .B(n510), .ZN(n508) );
  AO22D0HPBWP U671 ( .A1(scan_chain[40]), .A2(n509), .B1(scan_chain[39]), .B2(
        n508), .Z(DFF_40_mux_out) );
  OAI31D0HPBWP U672 ( .A1(n512), .A2(n511), .A3(n516), .B(n510), .ZN(n513) );
  AO22D0HPBWP U673 ( .A1(scan_chain[31]), .A2(n514), .B1(scan_chain[30]), .B2(
        n513), .Z(DFF_31_mux_out) );
  INVD0HPBWP U674 ( .I(n516), .ZN(n518) );
  INVD0HPBWP U675 ( .I(scan_chain[30]), .ZN(n517) );
  AOI221D0HPBWP U676 ( .A1(scan_chain[30]), .A2(n518), .B1(n517), .B2(n516), 
        .C(n515), .ZN(n520) );
  AO22D0HPBWP U677 ( .A1(scan_en), .A2(scan_chain[29]), .B1(n520), .B2(n519), 
        .Z(DFF_30_mux_out) );
  NR2D0HPBWP U678 ( .A1(scan_en), .A2(G15), .ZN(n521) );
  MUX2D0HPBWP U679 ( .I0(scan_chain[0]), .I1(scan_chain[1]), .S(n521), .Z(
        DFF_1_mux_out) );
endmodule

