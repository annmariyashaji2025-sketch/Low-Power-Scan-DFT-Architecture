/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : V-2023.12-SP4
// Date      : Thu Oct 29 12:56:52 2026
/////////////////////////////////////////////////////////////


module s1423_dual_4seg ( clk, rst_n, scan_in, scan_en, seg_sel, scan_test_en, 
        scan_out, G0, G1, G2, G3, G4, G5, G6, G7, G8, G9, G10, G11, G12, G13, 
        G14, G15, G16, G726, G729, G702, G727, G701BF );
  input [1:0] seg_sel;
  input clk, rst_n, scan_in, scan_en, scan_test_en, G0, G1, G2, G3, G4, G5, G6,
         G7, G8, G9, G10, G11, G12, G13, G14, G15, G16;
  output scan_out, G726, G729, G702, G727, G701BF;
  wire   n524, n525, en_seg1, en_seg2, en_seg3, gclk_seg0, gclk_seg1,
         gclk_seg2, gclk_seg3, G93, DFF_0_mux_out, DFF_73_mux_out,
         DFF_72_mux_out, DFF_71_mux_out, DFF_70_mux_out, DFF_69_mux_out,
         DFF_68_mux_out, DFF_67_mux_out, DFF_66_mux_out, DFF_65_mux_out,
         DFF_64_mux_out, DFF_63_mux_out, DFF_62_mux_out, DFF_61_mux_out,
         DFF_60_mux_out, DFF_59_mux_out, DFF_58_mux_out, DFF_57_mux_out,
         DFF_56_mux_out, DFF_55_mux_out, DFF_54_mux_out, DFF_53_mux_out,
         DFF_52_mux_out, DFF_51_mux_out, DFF_50_mux_out, DFF_49_mux_out,
         DFF_48_mux_out, DFF_47_mux_out, DFF_46_mux_out, DFF_45_mux_out,
         DFF_44_mux_out, DFF_43_mux_out, DFF_42_mux_out, DFF_41_mux_out,
         DFF_40_mux_out, DFF_39_mux_out, DFF_38_mux_out, DFF_37_mux_out,
         DFF_36_mux_out, DFF_35_mux_out, DFF_34_mux_out, DFF_33_mux_out,
         DFF_32_mux_out, DFF_31_mux_out, DFF_30_mux_out, DFF_29_mux_out,
         DFF_28_mux_out, DFF_27_mux_out, DFF_26_mux_out, DFF_25_mux_out,
         DFF_24_mux_out, DFF_23_mux_out, DFF_22_mux_out, DFF_21_mux_out,
         DFF_20_mux_out, DFF_19_mux_out, DFF_18_mux_out, DFF_17_mux_out,
         DFF_16_mux_out, DFF_15_mux_out, DFF_14_mux_out, DFF_13_mux_out,
         DFF_12_mux_out, DFF_11_mux_out, DFF_10_mux_out, DFF_9_mux_out,
         DFF_8_mux_out, DFF_7_mux_out, DFF_6_mux_out, DFF_5_mux_out,
         DFF_4_mux_out, DFF_3_mux_out, DFF_2_mux_out, DFF_1_mux_out, n283,
         n284, n286, n289, n292, n293, n294, n295, n296, n297, n298, n299,
         n300, n301, n302, n303, n304, n305, n306, n307, n308, n309, n310,
         n311, n312, n313, n314, n315, n316, n317, n318, n319, n320, n321,
         n322, n323, n324, n325, n326, n327, n328, n329, n330, n331, n332,
         n333, n334, n335, n336, n337, n338, n339, n340, n341, n342, n343,
         n344, n345, n346, n347, n348, n349, n350, n351, n352, n353, n354,
         n355, n356, n357, n358, n359, n360, n361, n362, n363, n364, n365,
         n366, n367, n368, n369, n370, n371, n372, n373, n374, n375, n376,
         n377, n378, n379, n380, n381, n382, n383, n384, n385, n386, n387,
         n388, n389, n390, n391, n392, n393, n394, n395, n396, n397, n398,
         n399, n400, n401, n402, n403, n404, n405, n406, n407, n408, n409,
         n410, n411, n412, n413, n414, n415, n416, n417, n418, n419, n420,
         n421, n422, n423, n424, n425, n426, n427, n428, n429, n430, n431,
         n432, n433, n434, n435, n436, n437, n438, n439, n440, n441, n442,
         n443, n444, n445, n446, n447, n448, n449, n450, n451, n452, n453,
         n454, n455, n456, n457, n458, n459, n460, n461, n462, n463, n464,
         n465, n466, n467, n468, n469, n470, n471, n472, n473, n474, n475,
         n476, n477, n478, n479, n480, n481, n482, n483, n484, n485, n486,
         n487, n488, n489, n490, n491, n492, n493, n494, n495, n496, n497,
         n498, n499, n500, n501, n502, n503, n504, n505, n506, n507, n508,
         n509, n510, n511, n512, n513, n514, n515, n516, n517, n518, n519,
         n520, n521, n522, n523;
  wire   [72:0] scan_chain;

  CKLNQD1HPBWP icg0 ( .CP(clk), .E(1'b1), .TE(scan_test_en), .Q(gclk_seg0) );
  CKLNQD1HPBWP icg1 ( .CP(clk), .E(en_seg1), .TE(scan_test_en), .Q(gclk_seg1)
         );
  CKLNQD1HPBWP icg2 ( .CP(clk), .E(en_seg2), .TE(scan_test_en), .Q(gclk_seg2)
         );
  CKLNQD1HPBWP icg3 ( .CP(clk), .E(en_seg3), .TE(scan_test_en), .Q(gclk_seg3)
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
  DFCNQD1HPBWP DFF_19_q_core_reg ( .D(DFF_19_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[19]) );
  DFCNQD1HPBWP DFF_20_q_core_reg ( .D(DFF_20_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[20]) );
  DFCNQD1HPBWP DFF_21_q_core_reg ( .D(DFF_21_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[21]) );
  DFCNQD1HPBWP DFF_22_q_core_reg ( .D(DFF_22_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[22]) );
  DFCNQD1HPBWP DFF_23_q_core_reg ( .D(DFF_23_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[23]) );
  DFCNQD1HPBWP DFF_24_q_core_reg ( .D(DFF_24_mux_out), .CP(gclk_seg1), .CDN(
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
  DFCNQD1HPBWP DFF_41_q_core_reg ( .D(DFF_41_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[41]) );
  DFCNQD1HPBWP DFF_42_q_core_reg ( .D(DFF_42_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[42]) );
  DFCNQD1HPBWP DFF_43_q_core_reg ( .D(DFF_43_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[43]) );
  DFCNQD1HPBWP DFF_44_q_core_reg ( .D(DFF_44_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[44]) );
  DFCNQD1HPBWP DFF_49_q_core_reg ( .D(DFF_49_mux_out), .CP(gclk_seg2), .CDN(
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
  DFCNQD1HPBWP DFF_56_q_core_reg ( .D(DFF_56_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[56]) );
  DFCNQD1HPBWP DFF_57_q_core_reg ( .D(DFF_57_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[57]) );
  DFCNQD1HPBWP DFF_58_q_core_reg ( .D(DFF_58_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[58]) );
  DFCNQD1HPBWP DFF_59_q_core_reg ( .D(DFF_59_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[59]) );
  DFCNQD1HPBWP DFF_60_q_core_reg ( .D(DFF_60_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[60]) );
  DFCNQD1HPBWP DFF_61_q_core_reg ( .D(DFF_61_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[61]) );
  DFCNQD1HPBWP DFF_62_q_core_reg ( .D(DFF_62_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[62]) );
  DFCNQD1HPBWP DFF_63_q_core_reg ( .D(DFF_63_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[63]) );
  DFCNQD1HPBWP DFF_64_q_core_reg ( .D(DFF_64_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[64]) );
  DFCNQD1HPBWP DFF_65_q_core_reg ( .D(DFF_65_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[65]) );
  DFCNQD1HPBWP DFF_66_q_core_reg ( .D(DFF_66_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[66]) );
  DFCNQD1HPBWP DFF_68_q_core_reg ( .D(DFF_68_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[68]) );
  DFCNQD1HPBWP DFF_70_q_core_reg ( .D(DFF_70_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[70]) );
  DFCNQD1HPBWP DFF_71_q_core_reg ( .D(DFF_71_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[71]) );
  DFCNQD1HPBWP DFF_72_q_core_reg ( .D(DFF_72_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[72]) );
  DFCNQD1HPBWP DFF_73_q_core_reg ( .D(DFF_73_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(n524) );
  DFCNQD1HPBWP DFF_69_q_core_reg ( .D(DFF_69_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .Q(scan_chain[69]) );
  DFCND1HPBWP DFF_67_q_core_reg ( .D(DFF_67_mux_out), .CP(gclk_seg3), .CDN(
        rst_n), .QN(n516) );
  DFCND1HPBWP DFF_31_q_core_reg ( .D(DFF_31_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[31]), .QN(n522) );
  DFCND1HPBWP DFF_30_q_core_reg ( .D(DFF_30_mux_out), .CP(gclk_seg1), .CDN(
        rst_n), .Q(scan_chain[30]), .QN(n523) );
  DFCND1HPBWP DFF_38_q_core_reg ( .D(DFF_38_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[38]) );
  DFCND1HPBWP DFF_40_q_core_reg ( .D(DFF_40_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[40]), .QN(n520) );
  DFCND1HPBWP DFF_39_q_core_reg ( .D(DFF_39_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[39]), .QN(n521) );
  DFCND1HPBWP DFF_45_q_core_reg ( .D(DFF_45_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[45]), .QN(n519) );
  DFCND1HPBWP DFF_46_q_core_reg ( .D(DFF_46_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[46]), .QN(n518) );
  DFCND1HPBWP DFF_47_q_core_reg ( .D(DFF_47_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[47]), .QN(n517) );
  DFCND1HPBWP DFF_48_q_core_reg ( .D(DFF_48_mux_out), .CP(gclk_seg2), .CDN(
        rst_n), .Q(scan_chain[48]) );
  CKND2D0HPBWP U364 ( .A1(scan_out), .A2(n510), .ZN(n283) );
  AO21D0HPBWP U365 ( .A1(G14), .A2(n327), .B(n462), .Z(n284) );
  INVD12HPBWP U366 ( .I(n283), .ZN(G729) );
  INVD0HPBWP U367 ( .I(G93), .ZN(n286) );
  INVD12HPBWP U368 ( .I(n286), .ZN(G726) );
  INVD12HPBWP U369 ( .I(n284), .ZN(G727) );
  INVD0HPBWP U370 ( .I(n524), .ZN(n289) );
  INVD12HPBWP U371 ( .I(n289), .ZN(scan_out) );
  INVD12HPBWP U372 ( .I(G15), .ZN(G701BF) );
  AO211D0HPBWP U373 ( .A1(n310), .A2(scan_chain[66]), .B(n309), .C(n308), .Z(
        n525) );
  INVD12HPBWP U374 ( .I(n525), .ZN(G702) );
  OAI22D0HPBWP U375 ( .A1(n307), .A2(n479), .B1(n463), .B2(n306), .ZN(n308) );
  INVD0HPBWP U376 ( .I(n498), .ZN(n310) );
  INVD0HPBWP U377 ( .I(scan_chain[11]), .ZN(n385) );
  INVD0HPBWP U378 ( .I(scan_chain[9]), .ZN(n379) );
  INVD0HPBWP U379 ( .I(scan_chain[22]), .ZN(n356) );
  CKND1HPBWP U380 ( .I(scan_en), .ZN(n510) );
  CKND2D0HPBWP U381 ( .A1(scan_chain[68]), .A2(n510), .ZN(n366) );
  INVD0HPBWP U382 ( .I(n366), .ZN(n462) );
  INVD0HPBWP U383 ( .I(scan_chain[54]), .ZN(n441) );
  INVD0HPBWP U384 ( .I(scan_chain[42]), .ZN(n323) );
  AOI22D0HPBWP U385 ( .A1(n462), .A2(n323), .B1(G8), .B2(n366), .ZN(n292) );
  MUX2D0HPBWP U386 ( .I0(scan_chain[62]), .I1(scan_chain[63]), .S(n292), .Z(
        n328) );
  CKND2D0HPBWP U387 ( .A1(n462), .A2(n328), .ZN(n297) );
  OAI22D0HPBWP U388 ( .A1(n462), .A2(G2), .B1(n441), .B2(n297), .ZN(n355) );
  INVD0HPBWP U389 ( .I(n297), .ZN(n295) );
  MAOI22D0HPBWP U390 ( .A1(scan_chain[53]), .A2(n295), .B1(n462), .B2(G1), 
        .ZN(n354) );
  INVD0HPBWP U391 ( .I(scan_chain[20]), .ZN(n359) );
  INVD0HPBWP U392 ( .I(scan_chain[52]), .ZN(n429) );
  OAI22D0HPBWP U393 ( .A1(n462), .A2(G0), .B1(n429), .B2(n297), .ZN(n360) );
  NR2D0HPBWP U394 ( .A1(n359), .A2(n360), .ZN(n293) );
  MAOI222D0HPBWP U395 ( .A(scan_chain[21]), .B(n354), .C(n293), .ZN(n294) );
  MAOI222D0HPBWP U396 ( .A(n356), .B(n355), .C(n294), .ZN(n296) );
  MAOI22D0HPBWP U397 ( .A1(scan_chain[55]), .A2(n295), .B1(n462), .B2(G3), 
        .ZN(n363) );
  MAOI222D0HPBWP U398 ( .A(scan_chain[23]), .B(n296), .C(n363), .ZN(n298) );
  INVD0HPBWP U399 ( .I(scan_chain[24]), .ZN(n357) );
  INVD0HPBWP U400 ( .I(scan_chain[56]), .ZN(n443) );
  OAI22D0HPBWP U401 ( .A1(n462), .A2(G4), .B1(n443), .B2(n297), .ZN(n358) );
  MAOI222D0HPBWP U402 ( .A(n298), .B(n357), .C(n358), .ZN(n486) );
  NR2D0HPBWP U403 ( .A1(scan_chain[2]), .A2(n486), .ZN(n485) );
  AN3D0HPBWP U404 ( .A1(n485), .A2(scan_chain[3]), .A3(n510), .Z(n488) );
  CKND2D0HPBWP U405 ( .A1(n488), .A2(scan_chain[4]), .ZN(n490) );
  NR2D0HPBWP U406 ( .A1(n490), .A2(scan_chain[5]), .ZN(n493) );
  CKND2D0HPBWP U407 ( .A1(n493), .A2(scan_chain[6]), .ZN(n492) );
  AOI21D0HPBWP U408 ( .A1(scan_chain[70]), .A2(n492), .B(scan_chain[7]), .ZN(
        n496) );
  ND3D0HPBWP U409 ( .A1(n496), .A2(scan_chain[8]), .A3(n510), .ZN(n495) );
  NR2D0HPBWP U410 ( .A1(n379), .A2(n495), .ZN(n377) );
  CKND2D0HPBWP U411 ( .A1(n377), .A2(scan_chain[10]), .ZN(n380) );
  NR2D0HPBWP U412 ( .A1(n385), .A2(n380), .ZN(n413) );
  INVD0HPBWP U413 ( .I(scan_chain[12]), .ZN(n382) );
  CKND2D0HPBWP U414 ( .A1(n413), .A2(n382), .ZN(n307) );
  CKND2D0HPBWP U415 ( .A1(scan_chain[70]), .A2(n307), .ZN(n391) );
  INVD0HPBWP U416 ( .I(scan_chain[17]), .ZN(n401) );
  CKND2D0HPBWP U417 ( .A1(n391), .A2(n401), .ZN(n399) );
  NR2D0HPBWP U418 ( .A1(n399), .A2(scan_chain[18]), .ZN(n499) );
  ND3D0HPBWP U419 ( .A1(n499), .A2(scan_chain[19]), .A3(n510), .ZN(n498) );
  OAI21D0HPBWP U420 ( .A1(scan_chain[72]), .A2(n492), .B(n366), .ZN(n309) );
  INVD0HPBWP U421 ( .I(scan_chain[65]), .ZN(n479) );
  INVD0HPBWP U422 ( .I(scan_chain[36]), .ZN(n435) );
  INVD0HPBWP U423 ( .I(scan_chain[16]), .ZN(n409) );
  AOI21D0HPBWP U424 ( .A1(scan_chain[69]), .A2(n498), .B(scan_chain[14]), .ZN(
        n502) );
  CKND2D0HPBWP U425 ( .A1(n502), .A2(scan_chain[15]), .ZN(n501) );
  NR2D0HPBWP U426 ( .A1(n409), .A2(n501), .ZN(n408) );
  INVD0HPBWP U427 ( .I(scan_chain[57]), .ZN(n301) );
  INVD0HPBWP U428 ( .I(scan_chain[55]), .ZN(n444) );
  AOI22D0HPBWP U429 ( .A1(scan_chain[60]), .A2(n444), .B1(scan_chain[59]), 
        .B2(n441), .ZN(n299) );
  OAI221D0HPBWP U430 ( .A1(n444), .A2(scan_chain[60]), .B1(n441), .B2(
        scan_chain[59]), .C(n299), .ZN(n300) );
  AOI221D0HPBWP U431 ( .A1(scan_chain[52]), .A2(n301), .B1(n429), .B2(
        scan_chain[57]), .C(n300), .ZN(n305) );
  INVD0HPBWP U432 ( .I(scan_chain[53]), .ZN(n437) );
  NR4D0HPBWP U433 ( .A1(scan_chain[58]), .A2(scan_chain[57]), .A3(
        scan_chain[59]), .A4(scan_chain[60]), .ZN(n303) );
  OAI22D0HPBWP U434 ( .A1(n437), .A2(scan_chain[58]), .B1(n443), .B2(n303), 
        .ZN(n302) );
  AOI221D0HPBWP U435 ( .A1(n437), .A2(scan_chain[58]), .B1(n303), .B2(n443), 
        .C(n302), .ZN(n304) );
  CKND2D0HPBWP U436 ( .A1(n305), .A2(n304), .ZN(n418) );
  NR2D0HPBWP U437 ( .A1(n418), .A2(scan_chain[61]), .ZN(n365) );
  INVD0HPBWP U438 ( .I(scan_chain[44]), .ZN(n468) );
  AOI31D0HPBWP U439 ( .A1(n365), .A2(G16), .A3(n468), .B(n366), .ZN(n324) );
  INVD0HPBWP U440 ( .I(n324), .ZN(n414) );
  MUX2ND0HPBWP U441 ( .I0(n408), .I1(n391), .S(n414), .ZN(n425) );
  NR2D0HPBWP U442 ( .A1(n435), .A2(n425), .ZN(n433) );
  CKND2D0HPBWP U443 ( .A1(n433), .A2(scan_chain[37]), .ZN(n465) );
  CKND2D0HPBWP U444 ( .A1(scan_chain[69]), .A2(n465), .ZN(n447) );
  CKND2D0HPBWP U445 ( .A1(scan_chain[31]), .A2(n447), .ZN(n459) );
  INVD0HPBWP U446 ( .I(n459), .ZN(n457) );
  ND3D0HPBWP U447 ( .A1(n457), .A2(scan_chain[39]), .A3(scan_chain[40]), .ZN(
        n463) );
  NR2D0HPBWP U448 ( .A1(n516), .A2(scan_en), .ZN(n481) );
  INVD0HPBWP U449 ( .I(n481), .ZN(n306) );
  INVD0HPBWP U450 ( .I(scan_chain[51]), .ZN(n422) );
  INVD0HPBWP U451 ( .I(scan_chain[50]), .ZN(n344) );
  CKND2D0HPBWP U452 ( .A1(scan_chain[48]), .A2(n510), .ZN(n475) );
  OAI31D0HPBWP U453 ( .A1(scan_chain[51]), .A2(scan_chain[50]), .A3(
        scan_chain[49]), .B(n510), .ZN(n312) );
  AOI22D0HPBWP U454 ( .A1(scan_chain[49]), .A2(n519), .B1(n312), .B2(n475), 
        .ZN(n311) );
  OAI221D0HPBWP U455 ( .A1(n519), .A2(scan_chain[49]), .B1(n475), .B2(n312), 
        .C(n311), .ZN(n313) );
  AOI221D0HPBWP U456 ( .A1(scan_chain[46]), .A2(n344), .B1(n518), .B2(
        scan_chain[50]), .C(n313), .ZN(n314) );
  OAI221D0HPBWP U457 ( .A1(scan_chain[47]), .A2(n422), .B1(n517), .B2(
        scan_chain[51]), .C(n314), .ZN(n327) );
  INVD0HPBWP U458 ( .I(scan_chain[71]), .ZN(n480) );
  NR2D0HPBWP U459 ( .A1(n480), .A2(scan_en), .ZN(G93) );
  CKND2D0HPBWP U460 ( .A1(G14), .A2(n510), .ZN(n451) );
  NR2D0HPBWP U461 ( .A1(n451), .A2(G11), .ZN(n513) );
  INVD0HPBWP U462 ( .I(n513), .ZN(n484) );
  INVD0HPBWP U463 ( .I(n451), .ZN(n514) );
  CKND2D0HPBWP U464 ( .A1(n514), .A2(G11), .ZN(n482) );
  CKND2D0HPBWP U465 ( .A1(n510), .A2(n482), .ZN(n512) );
  MOAI22D0HPBWP U466 ( .A1(n516), .A2(n484), .B1(scan_chain[66]), .B2(n512), 
        .ZN(DFF_67_mux_out) );
  OAI22D0HPBWP U467 ( .A1(scan_chain[13]), .A2(n451), .B1(n510), .B2(n382), 
        .ZN(DFF_13_mux_out) );
  INVD0HPBWP U468 ( .I(scan_chain[69]), .ZN(n464) );
  IOA21D0HPBWP U469 ( .A1(G14), .A2(G13), .B(n510), .ZN(n320) );
  INVD0HPBWP U470 ( .I(G10), .ZN(n318) );
  INVD0HPBWP U471 ( .I(scan_chain[64]), .ZN(n478) );
  NR2D0HPBWP U472 ( .A1(n478), .A2(scan_en), .ZN(n317) );
  OAI221D0HPBWP U473 ( .A1(G10), .A2(scan_chain[70]), .B1(n318), .B2(
        scan_chain[69]), .C(n317), .ZN(n315) );
  OAI211D0HPBWP U474 ( .A1(n464), .A2(n510), .B(n320), .C(n315), .ZN(
        DFF_70_mux_out) );
  OAI21D0HPBWP U475 ( .A1(n462), .A2(G10), .B(n317), .ZN(n316) );
  OAI211D0HPBWP U476 ( .A1(n516), .A2(n510), .B(n320), .C(n316), .ZN(
        DFF_68_mux_out) );
  INVD0HPBWP U477 ( .I(scan_chain[68]), .ZN(n411) );
  OAI221D0HPBWP U478 ( .A1(G10), .A2(scan_chain[69]), .B1(n318), .B2(n462), 
        .C(n317), .ZN(n319) );
  OAI211D0HPBWP U479 ( .A1(n411), .A2(n510), .B(n320), .C(n319), .ZN(
        DFF_69_mux_out) );
  INVD0HPBWP U480 ( .I(n327), .ZN(n332) );
  NR2D0HPBWP U481 ( .A1(n332), .A2(scan_chain[43]), .ZN(n321) );
  OAI22D0HPBWP U482 ( .A1(n321), .A2(n451), .B1(n510), .B2(n323), .ZN(
        DFF_43_mux_out) );
  CKND2D0HPBWP U483 ( .A1(n514), .A2(n327), .ZN(n477) );
  INVD0HPBWP U484 ( .I(G14), .ZN(n331) );
  OAI21D0HPBWP U485 ( .A1(n331), .A2(n327), .B(n510), .ZN(n322) );
  MOAI22D0HPBWP U486 ( .A1(n477), .A2(n468), .B1(scan_chain[43]), .B2(n322), 
        .ZN(DFF_44_mux_out) );
  MOAI22D0HPBWP U487 ( .A1(n477), .A2(n323), .B1(scan_chain[41]), .B2(n322), 
        .ZN(DFF_42_mux_out) );
  CKND2D0HPBWP U488 ( .A1(n324), .A2(n409), .ZN(n416) );
  INVD0HPBWP U489 ( .I(scan_chain[70]), .ZN(n412) );
  AOI221D0HPBWP U490 ( .A1(scan_chain[70]), .A2(n382), .B1(n412), .B2(
        scan_chain[13]), .C(n324), .ZN(n325) );
  INR2D0HPBWP U491 ( .A1(n416), .B1(n325), .ZN(n419) );
  NR2D0HPBWP U492 ( .A1(n419), .A2(scan_chain[41]), .ZN(n326) );
  OAI22D0HPBWP U493 ( .A1(n326), .A2(n451), .B1(n510), .B2(n520), .ZN(
        DFF_41_mux_out) );
  AOI221D0HPBWP U494 ( .A1(n327), .A2(G14), .B1(n464), .B2(G14), .C(scan_en), 
        .ZN(n335) );
  AOI21D0HPBWP U495 ( .A1(n332), .A2(scan_chain[69]), .B(n451), .ZN(n336) );
  AO222D0HPBWP U496 ( .A1(n335), .A2(G8), .B1(scan_chain[58]), .B2(scan_en), 
        .C1(scan_chain[59]), .C2(n336), .Z(DFF_59_mux_out) );
  INVD0HPBWP U497 ( .I(scan_chain[72]), .ZN(n483) );
  ND4D0HPBWP U498 ( .A1(n514), .A2(scan_chain[61]), .A3(n419), .A4(n328), .ZN(
        n329) );
  OAI21D0HPBWP U499 ( .A1(n483), .A2(n510), .B(n329), .ZN(DFF_73_mux_out) );
  OA32D0HPBWP U500 ( .A1(scan_en), .A2(scan_chain[68]), .A3(G7), .B1(n477), 
        .B2(n411), .Z(n348) );
  ND4D0HPBWP U501 ( .A1(scan_chain[28]), .A2(scan_chain[27]), .A3(
        scan_chain[26]), .A4(scan_chain[25]), .ZN(n509) );
  AO221D0HPBWP U502 ( .A1(G15), .A2(scan_chain[0]), .B1(G701BF), .B2(
        scan_chain[1]), .C(n509), .Z(n350) );
  NR2D0HPBWP U503 ( .A1(n350), .A2(n359), .ZN(n349) );
  CKND2D0HPBWP U504 ( .A1(scan_chain[21]), .A2(n349), .ZN(n346) );
  NR2D0HPBWP U505 ( .A1(n346), .A2(n356), .ZN(n345) );
  CKND2D0HPBWP U506 ( .A1(scan_chain[23]), .A2(n345), .ZN(n338) );
  MUX2ND0HPBWP U507 ( .I0(n357), .I1(scan_chain[24]), .S(n338), .ZN(n330) );
  MOAI22D0HPBWP U508 ( .A1(n348), .A2(n330), .B1(scan_en), .B2(scan_chain[23]), 
        .ZN(DFF_24_mux_out) );
  AOI21D0HPBWP U509 ( .A1(n332), .A2(n462), .B(n331), .ZN(n342) );
  NR2D0HPBWP U510 ( .A1(n342), .A2(scan_chain[41]), .ZN(n341) );
  INR2D0HPBWP U511 ( .A1(scan_chain[41]), .B1(n342), .ZN(n340) );
  AOI222D0HPBWP U512 ( .A1(scan_chain[50]), .A2(n342), .B1(G1), .B2(n341), 
        .C1(G4), .C2(n340), .ZN(n333) );
  MAOI22D0HPBWP U513 ( .A1(n333), .A2(n510), .B1(n510), .B2(scan_chain[49]), 
        .ZN(DFF_50_mux_out) );
  AOI222D0HPBWP U514 ( .A1(scan_chain[49]), .A2(n342), .B1(G0), .B2(n341), 
        .C1(G3), .C2(n340), .ZN(n334) );
  MAOI22D0HPBWP U515 ( .A1(n334), .A2(n510), .B1(n510), .B2(scan_chain[48]), 
        .ZN(DFF_49_mux_out) );
  AO222D0HPBWP U516 ( .A1(scan_en), .A2(scan_chain[62]), .B1(scan_chain[63]), 
        .B2(n336), .C1(G11), .C2(n335), .Z(DFF_63_mux_out) );
  AO222D0HPBWP U517 ( .A1(n336), .A2(scan_chain[60]), .B1(scan_chain[59]), 
        .B2(scan_en), .C1(n335), .C2(G9), .Z(DFF_60_mux_out) );
  AO222D0HPBWP U518 ( .A1(scan_en), .A2(scan_chain[61]), .B1(scan_chain[62]), 
        .B2(n336), .C1(n335), .C2(G10), .Z(DFF_62_mux_out) );
  AO222D0HPBWP U519 ( .A1(n336), .A2(scan_chain[58]), .B1(scan_chain[57]), 
        .B2(scan_en), .C1(n335), .C2(G7), .Z(DFF_58_mux_out) );
  AO222D0HPBWP U520 ( .A1(n336), .A2(scan_chain[57]), .B1(scan_chain[56]), 
        .B2(scan_en), .C1(n335), .C2(G6), .Z(DFF_57_mux_out) );
  OAI21D0HPBWP U521 ( .A1(scan_chain[21]), .A2(n349), .B(n346), .ZN(n337) );
  OAI22D0HPBWP U522 ( .A1(n348), .A2(n337), .B1(n510), .B2(n359), .ZN(
        DFF_21_mux_out) );
  OAI21D0HPBWP U523 ( .A1(scan_chain[23]), .A2(n345), .B(n338), .ZN(n339) );
  OAI22D0HPBWP U524 ( .A1(n348), .A2(n339), .B1(n510), .B2(n356), .ZN(
        DFF_23_mux_out) );
  AOI222D0HPBWP U525 ( .A1(scan_chain[51]), .A2(n342), .B1(G2), .B2(n341), 
        .C1(G5), .C2(n340), .ZN(n343) );
  AOI22D0HPBWP U526 ( .A1(scan_en), .A2(n344), .B1(n343), .B2(n510), .ZN(
        DFF_51_mux_out) );
  AOI211D0HPBWP U527 ( .A1(n356), .A2(n346), .B(n345), .C(n348), .ZN(n347) );
  AO21D0HPBWP U528 ( .A1(scan_chain[21]), .A2(scan_en), .B(n347), .Z(
        DFF_22_mux_out) );
  AOI211D0HPBWP U529 ( .A1(n359), .A2(n350), .B(n349), .C(n348), .ZN(n351) );
  AO21D0HPBWP U530 ( .A1(scan_chain[19]), .A2(scan_en), .B(n351), .Z(
        DFF_20_mux_out) );
  OAI21D0HPBWP U531 ( .A1(n485), .A2(scan_chain[3]), .B(n514), .ZN(n352) );
  MOAI22D0HPBWP U532 ( .A1(n488), .A2(n352), .B1(scan_en), .B2(scan_chain[2]), 
        .ZN(DFF_3_mux_out) );
  AOI22D0HPBWP U533 ( .A1(scan_chain[69]), .A2(scan_chain[40]), .B1(
        scan_chain[37]), .B2(n464), .ZN(n353) );
  INVD0HPBWP U534 ( .I(scan_chain[13]), .ZN(n407) );
  AOI221D0HPBWP U535 ( .A1(n462), .A2(n353), .B1(n366), .B2(n407), .C(n451), 
        .ZN(n371) );
  INVD0HPBWP U536 ( .I(G5), .ZN(n367) );
  MAOI22D0HPBWP U537 ( .A1(n356), .A2(n355), .B1(scan_chain[21]), .B2(n354), 
        .ZN(n362) );
  AOI22D0HPBWP U538 ( .A1(n360), .A2(n359), .B1(n358), .B2(n357), .ZN(n361) );
  OAI211D0HPBWP U539 ( .A1(scan_chain[23]), .A2(n363), .B(n362), .C(n361), 
        .ZN(n364) );
  OAI221D0HPBWP U540 ( .A1(n462), .A2(n367), .B1(n366), .B2(n365), .C(n364), 
        .ZN(n368) );
  AOI211D0HPBWP U541 ( .A1(n419), .A2(n368), .B(n486), .C(n451), .ZN(n370) );
  OAI21D0HPBWP U542 ( .A1(n462), .A2(G6), .B(n414), .ZN(n369) );
  MUX2ND0HPBWP U543 ( .I0(n371), .I1(n370), .S(n369), .ZN(n372) );
  OAI21D0HPBWP U544 ( .A1(n510), .A2(n412), .B(n372), .ZN(DFF_71_mux_out) );
  INVD0HPBWP U545 ( .I(scan_chain[6]), .ZN(n375) );
  CKND2D0HPBWP U546 ( .A1(n514), .A2(n496), .ZN(n374) );
  ND4D0HPBWP U547 ( .A1(scan_chain[70]), .A2(n514), .A3(scan_chain[7]), .A4(
        n492), .ZN(n373) );
  OAI211D0HPBWP U548 ( .A1(n375), .A2(n510), .B(n374), .C(n373), .ZN(
        DFF_7_mux_out) );
  AOI211D0HPBWP U549 ( .A1(n495), .A2(n379), .B(n377), .C(n451), .ZN(n376) );
  AO21D0HPBWP U550 ( .A1(scan_chain[8]), .A2(scan_en), .B(n376), .Z(
        DFF_9_mux_out) );
  OAI211D0HPBWP U551 ( .A1(n377), .A2(scan_chain[10]), .B(n514), .C(n380), 
        .ZN(n378) );
  OAI21D0HPBWP U552 ( .A1(n379), .A2(n510), .B(n378), .ZN(DFF_10_mux_out) );
  AOI211D0HPBWP U553 ( .A1(n380), .A2(n385), .B(n413), .C(n451), .ZN(n381) );
  AO21D0HPBWP U554 ( .A1(scan_chain[10]), .A2(scan_en), .B(n381), .Z(
        DFF_11_mux_out) );
  INVD0HPBWP U555 ( .I(n413), .ZN(n383) );
  OAI221D0HPBWP U556 ( .A1(n413), .A2(scan_chain[12]), .B1(n383), .B2(n382), 
        .C(n514), .ZN(n384) );
  OAI21D0HPBWP U557 ( .A1(n510), .A2(n385), .B(n384), .ZN(DFF_12_mux_out) );
  INVD0HPBWP U558 ( .I(n391), .ZN(n387) );
  OAI221D0HPBWP U559 ( .A1(n387), .A2(n401), .B1(n391), .B2(scan_chain[17]), 
        .C(n514), .ZN(n386) );
  OAI21D0HPBWP U560 ( .A1(n510), .A2(n409), .B(n386), .ZN(DFF_17_mux_out) );
  INVD0HPBWP U561 ( .I(scan_chain[32]), .ZN(n398) );
  NR2D0HPBWP U562 ( .A1(n398), .A2(n387), .ZN(n395) );
  OAI21D0HPBWP U563 ( .A1(scan_chain[32]), .A2(n391), .B(n514), .ZN(n388) );
  OAI22D0HPBWP U564 ( .A1(n395), .A2(n388), .B1(n510), .B2(n522), .ZN(
        DFF_32_mux_out) );
  AOI31D0HPBWP U565 ( .A1(scan_chain[32]), .A2(scan_chain[33]), .A3(n391), .B(
        scan_chain[34]), .ZN(n390) );
  CKND2D0HPBWP U566 ( .A1(scan_chain[34]), .A2(n395), .ZN(n389) );
  CKND2D0HPBWP U567 ( .A1(n514), .A2(n389), .ZN(n397) );
  MOAI22D0HPBWP U568 ( .A1(n390), .A2(n397), .B1(scan_en), .B2(scan_chain[33]), 
        .ZN(DFF_34_mux_out) );
  AOI31D0HPBWP U569 ( .A1(scan_chain[34]), .A2(scan_chain[32]), .A3(n391), .B(
        n464), .ZN(n392) );
  NR2D0HPBWP U570 ( .A1(n451), .A2(n392), .ZN(n403) );
  NR2D0HPBWP U571 ( .A1(scan_en), .A2(n403), .ZN(n393) );
  INVD0HPBWP U572 ( .I(scan_chain[27]), .ZN(n506) );
  INVD0HPBWP U573 ( .I(scan_chain[28]), .ZN(n449) );
  CKND2D0HPBWP U574 ( .A1(n514), .A2(n392), .ZN(n402) );
  OAI22D0HPBWP U575 ( .A1(n393), .A2(n506), .B1(n449), .B2(n402), .ZN(
        DFF_28_mux_out) );
  INVD0HPBWP U576 ( .I(scan_chain[26]), .ZN(n505) );
  OAI22D0HPBWP U577 ( .A1(n393), .A2(n505), .B1(n402), .B2(n506), .ZN(
        DFF_27_mux_out) );
  INVD0HPBWP U578 ( .I(scan_chain[25]), .ZN(n504) );
  OAI22D0HPBWP U579 ( .A1(n393), .A2(n504), .B1(n402), .B2(n505), .ZN(
        DFF_26_mux_out) );
  CKND2D0HPBWP U580 ( .A1(n395), .A2(scan_chain[33]), .ZN(n394) );
  OAI21D0HPBWP U581 ( .A1(n395), .A2(scan_chain[33]), .B(n394), .ZN(n396) );
  OAI22D0HPBWP U582 ( .A1(n510), .A2(n398), .B1(n397), .B2(n396), .ZN(
        DFF_33_mux_out) );
  AOI32D0HPBWP U583 ( .A1(scan_chain[18]), .A2(n514), .A3(n399), .B1(n499), 
        .B2(n514), .ZN(n400) );
  OAI21D0HPBWP U584 ( .A1(n510), .A2(n401), .B(n400), .ZN(DFF_18_mux_out) );
  INVD0HPBWP U585 ( .I(n402), .ZN(n404) );
  AO222D0HPBWP U586 ( .A1(scan_en), .A2(scan_chain[24]), .B1(n404), .B2(
        scan_chain[25]), .C1(n403), .C2(G12), .Z(DFF_25_mux_out) );
  CKND2D0HPBWP U587 ( .A1(n514), .A2(n502), .ZN(n406) );
  ND4D0HPBWP U588 ( .A1(scan_chain[69]), .A2(n514), .A3(scan_chain[14]), .A4(
        n498), .ZN(n405) );
  OAI211D0HPBWP U589 ( .A1(n407), .A2(n510), .B(n406), .C(n405), .ZN(
        DFF_14_mux_out) );
  AOI211D0HPBWP U590 ( .A1(n501), .A2(n409), .B(n408), .C(n451), .ZN(n410) );
  AO21D0HPBWP U591 ( .A1(scan_chain[15]), .A2(scan_en), .B(n410), .Z(
        DFF_16_mux_out) );
  OA32D0HPBWP U592 ( .A1(scan_en), .A2(scan_chain[68]), .A3(G9), .B1(n477), 
        .B2(n411), .Z(n446) );
  AOI32D0HPBWP U593 ( .A1(scan_chain[12]), .A2(n414), .A3(n413), .B1(n412), 
        .B2(n414), .ZN(n417) );
  INVD0HPBWP U594 ( .I(n418), .ZN(n415) );
  AOI221D0HPBWP U595 ( .A1(n501), .A2(n417), .B1(n416), .B2(n417), .C(n415), 
        .ZN(n421) );
  AOI221D0HPBWP U596 ( .A1(n419), .A2(scan_chain[61]), .B1(n418), .B2(
        scan_chain[61]), .C(n421), .ZN(n420) );
  MOAI22D0HPBWP U597 ( .A1(n446), .A2(n420), .B1(scan_en), .B2(scan_chain[60]), 
        .ZN(DFF_61_mux_out) );
  CKND2D0HPBWP U598 ( .A1(scan_chain[52]), .A2(n421), .ZN(n427) );
  OAI21D0HPBWP U599 ( .A1(scan_chain[52]), .A2(n421), .B(n427), .ZN(n423) );
  OAI22D0HPBWP U600 ( .A1(n446), .A2(n423), .B1(n510), .B2(n422), .ZN(
        DFF_52_mux_out) );
  NR2D0HPBWP U601 ( .A1(n425), .A2(n451), .ZN(n431) );
  INVD0HPBWP U602 ( .I(scan_chain[35]), .ZN(n424) );
  AOI32D0HPBWP U603 ( .A1(n514), .A2(scan_chain[35]), .A3(n425), .B1(n431), 
        .B2(n424), .ZN(n426) );
  MOAI22D0HPBWP U604 ( .A1(n433), .A2(n426), .B1(scan_en), .B2(scan_chain[34]), 
        .ZN(DFF_35_mux_out) );
  NR2D0HPBWP U605 ( .A1(n427), .A2(n437), .ZN(n436) );
  AO211D0HPBWP U606 ( .A1(n437), .A2(n427), .B(n436), .C(n446), .Z(n428) );
  OAI21D0HPBWP U607 ( .A1(n429), .A2(n510), .B(n428), .ZN(DFF_53_mux_out) );
  INVD0HPBWP U608 ( .I(n433), .ZN(n430) );
  AOI32D0HPBWP U609 ( .A1(n431), .A2(scan_chain[35]), .A3(n430), .B1(scan_en), 
        .B2(scan_chain[35]), .ZN(n432) );
  OAI31D0HPBWP U610 ( .A1(n433), .A2(n435), .A3(n451), .B(n432), .ZN(
        DFF_36_mux_out) );
  OAI211D0HPBWP U611 ( .A1(n433), .A2(scan_chain[37]), .B(n514), .C(n465), 
        .ZN(n434) );
  OAI21D0HPBWP U612 ( .A1(n435), .A2(n510), .B(n434), .ZN(DFF_37_mux_out) );
  CKND2D0HPBWP U613 ( .A1(scan_chain[54]), .A2(n436), .ZN(n439) );
  OAI21D0HPBWP U614 ( .A1(scan_chain[54]), .A2(n436), .B(n439), .ZN(n438) );
  OAI22D0HPBWP U615 ( .A1(n446), .A2(n438), .B1(n510), .B2(n437), .ZN(
        DFF_54_mux_out) );
  NR2D0HPBWP U616 ( .A1(n439), .A2(n444), .ZN(n442) );
  AO211D0HPBWP U617 ( .A1(n444), .A2(n439), .B(n442), .C(n446), .Z(n440) );
  OAI21D0HPBWP U618 ( .A1(n441), .A2(n510), .B(n440), .ZN(DFF_55_mux_out) );
  MUX2ND0HPBWP U619 ( .I0(scan_chain[56]), .I1(n443), .S(n442), .ZN(n445) );
  OAI22D0HPBWP U620 ( .A1(n446), .A2(n445), .B1(n510), .B2(n444), .ZN(
        DFF_56_mux_out) );
  CKND2D0HPBWP U621 ( .A1(scan_chain[29]), .A2(n447), .ZN(n453) );
  OAI211D0HPBWP U622 ( .A1(scan_chain[29]), .A2(n447), .B(n459), .C(n453), 
        .ZN(n448) );
  OAI22D0HPBWP U623 ( .A1(n510), .A2(n449), .B1(n451), .B2(n448), .ZN(
        DFF_29_mux_out) );
  NR2D0HPBWP U624 ( .A1(n453), .A2(n451), .ZN(n452) );
  AOI32D0HPBWP U625 ( .A1(n452), .A2(scan_chain[30]), .A3(n459), .B1(scan_en), 
        .B2(scan_chain[30]), .ZN(n450) );
  OAI31D0HPBWP U626 ( .A1(n457), .A2(n522), .A3(n451), .B(n450), .ZN(
        DFF_31_mux_out) );
  AOI32D0HPBWP U627 ( .A1(n514), .A2(scan_chain[30]), .A3(n453), .B1(n452), 
        .B2(n523), .ZN(n454) );
  MOAI22D0HPBWP U628 ( .A1(n457), .A2(n454), .B1(scan_en), .B2(scan_chain[29]), 
        .ZN(DFF_30_mux_out) );
  CKND2D0HPBWP U629 ( .A1(n457), .A2(scan_chain[39]), .ZN(n455) );
  CKND2D0HPBWP U630 ( .A1(n514), .A2(n455), .ZN(n461) );
  MUX2ND0HPBWP U631 ( .I0(n457), .I1(n459), .S(scan_chain[38]), .ZN(n456) );
  MOAI22D0HPBWP U632 ( .A1(n461), .A2(n456), .B1(scan_en), .B2(scan_chain[37]), 
        .ZN(DFF_38_mux_out) );
  AOI31D0HPBWP U633 ( .A1(G14), .A2(n457), .A3(n463), .B(scan_en), .ZN(n458)
         );
  OAI22D0HPBWP U634 ( .A1(n458), .A2(n521), .B1(n520), .B2(n461), .ZN(
        DFF_40_mux_out) );
  OAI21D0HPBWP U635 ( .A1(n459), .A2(n461), .B(n510), .ZN(n460) );
  MOAI22D0HPBWP U636 ( .A1(n521), .A2(n461), .B1(scan_chain[38]), .B2(n460), 
        .ZN(DFF_39_mux_out) );
  OAI221D0HPBWP U637 ( .A1(scan_chain[69]), .A2(n465), .B1(n464), .B2(n463), 
        .C(n462), .ZN(n466) );
  CKND2D0HPBWP U638 ( .A1(scan_chain[45]), .A2(n466), .ZN(n469) );
  OAI21D0HPBWP U639 ( .A1(scan_chain[45]), .A2(n466), .B(n469), .ZN(n467) );
  OAI22D0HPBWP U640 ( .A1(n510), .A2(n468), .B1(n477), .B2(n467), .ZN(
        DFF_45_mux_out) );
  NR2D0HPBWP U641 ( .A1(n469), .A2(n518), .ZN(n471) );
  AO211D0HPBWP U642 ( .A1(n518), .A2(n469), .B(n471), .C(n477), .Z(n470) );
  OAI21D0HPBWP U643 ( .A1(n519), .A2(n510), .B(n470), .ZN(DFF_46_mux_out) );
  CKND2D0HPBWP U644 ( .A1(scan_chain[47]), .A2(n471), .ZN(n473) );
  OAI21D0HPBWP U645 ( .A1(scan_chain[47]), .A2(n471), .B(n473), .ZN(n472) );
  OAI22D0HPBWP U646 ( .A1(n510), .A2(n518), .B1(n477), .B2(n472), .ZN(
        DFF_47_mux_out) );
  INVD0HPBWP U647 ( .I(n475), .ZN(n474) );
  MUX2ND0HPBWP U648 ( .I0(n475), .I1(n474), .S(n473), .ZN(n476) );
  OAI22D0HPBWP U649 ( .A1(n510), .A2(n517), .B1(n477), .B2(n476), .ZN(
        DFF_48_mux_out) );
  OAI222D0HPBWP U650 ( .A1(n484), .A2(n479), .B1(n482), .B2(scan_chain[72]), 
        .C1(n510), .C2(n478), .ZN(DFF_65_mux_out) );
  OAI222D0HPBWP U651 ( .A1(n484), .A2(n483), .B1(n482), .B2(n481), .C1(n510), 
        .C2(n480), .ZN(DFF_72_mux_out) );
  IOA21D0HPBWP U652 ( .A1(seg_sel[0]), .A2(seg_sel[1]), .B(scan_en), .ZN(
        en_seg3) );
  IND2D0HPBWP U653 ( .A1(seg_sel[1]), .B1(scan_en), .ZN(en_seg2) );
  OR2D0HPBWP U654 ( .A1(seg_sel[0]), .A2(en_seg2), .Z(en_seg1) );
  AOI32D0HPBWP U655 ( .A1(scan_chain[2]), .A2(n514), .A3(n486), .B1(n485), 
        .B2(n514), .ZN(n487) );
  IOA21D0HPBWP U656 ( .A1(scan_en), .A2(scan_chain[1]), .B(n487), .ZN(
        DFF_2_mux_out) );
  OAI211D0HPBWP U657 ( .A1(n488), .A2(scan_chain[4]), .B(n514), .C(n490), .ZN(
        n489) );
  IOA21D0HPBWP U658 ( .A1(scan_chain[3]), .A2(scan_en), .B(n489), .ZN(
        DFF_4_mux_out) );
  AOI32D0HPBWP U659 ( .A1(scan_chain[5]), .A2(n514), .A3(n490), .B1(n493), 
        .B2(n514), .ZN(n491) );
  IOA21D0HPBWP U660 ( .A1(scan_en), .A2(scan_chain[4]), .B(n491), .ZN(
        DFF_5_mux_out) );
  OAI211D0HPBWP U661 ( .A1(n493), .A2(scan_chain[6]), .B(n514), .C(n492), .ZN(
        n494) );
  IOA21D0HPBWP U662 ( .A1(scan_chain[5]), .A2(scan_en), .B(n494), .ZN(
        DFF_6_mux_out) );
  OAI211D0HPBWP U663 ( .A1(n496), .A2(scan_chain[8]), .B(n514), .C(n495), .ZN(
        n497) );
  IOA21D0HPBWP U664 ( .A1(scan_chain[7]), .A2(scan_en), .B(n497), .ZN(
        DFF_8_mux_out) );
  OAI211D0HPBWP U665 ( .A1(n499), .A2(scan_chain[19]), .B(n514), .C(n498), 
        .ZN(n500) );
  IOA21D0HPBWP U666 ( .A1(scan_chain[18]), .A2(scan_en), .B(n500), .ZN(
        DFF_19_mux_out) );
  OAI211D0HPBWP U667 ( .A1(n502), .A2(scan_chain[15]), .B(n514), .C(n501), 
        .ZN(n503) );
  IOA21D0HPBWP U668 ( .A1(scan_chain[14]), .A2(scan_en), .B(n503), .ZN(
        DFF_15_mux_out) );
  ND4D0HPBWP U669 ( .A1(n506), .A2(n505), .A3(n504), .A4(G701BF), .ZN(n507) );
  OAI21D0HPBWP U670 ( .A1(scan_chain[28]), .A2(n507), .B(scan_chain[0]), .ZN(
        n508) );
  OAI21D0HPBWP U671 ( .A1(G15), .A2(n509), .B(n508), .ZN(n511) );
  MUX2D0HPBWP U672 ( .I0(scan_in), .I1(n511), .S(n510), .Z(DFF_0_mux_out) );
  AO22D0HPBWP U673 ( .A1(scan_chain[66]), .A2(n513), .B1(scan_chain[65]), .B2(
        n512), .Z(DFF_66_mux_out) );
  AO22D0HPBWP U674 ( .A1(scan_en), .A2(scan_chain[63]), .B1(n514), .B2(G13), 
        .Z(DFF_64_mux_out) );
  NR2D0HPBWP U675 ( .A1(scan_en), .A2(G15), .ZN(n515) );
  MUX2D0HPBWP U676 ( .I0(scan_chain[0]), .I1(scan_chain[1]), .S(n515), .Z(
        DFF_1_mux_out) );
endmodule

