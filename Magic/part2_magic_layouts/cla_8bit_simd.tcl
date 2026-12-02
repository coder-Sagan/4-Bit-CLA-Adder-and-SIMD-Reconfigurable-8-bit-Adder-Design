# ==============================================================================
# Part-II  cla_8bit_simd : SIMD-reconfigurable 8-bit CLA  (matches .subckt cla_8bit_simd)
#   CLA0 (bits 3:0) + simd_gating_cell + CLA1 (bits 7:4) + 9 x inv_1x 20L/10L output loads
#   carry: CLA0.c4 (c4_low) -> m3 -> gating cell (row 4) -> m3 -> CLA1.c0 bus
# Floorplan: 8 bit-slices on a uniform 175L vertical pitch (bit i at y = 175*i);
#   inputs on the left edge (metal1), sums/carry on the right (metal3 -> loads).
# Needs in the same directory: cla_4bit.mag, inv_1x.mag, simd_gating_cell.mag
# ==============================================================================
cellname rename (UNNAMED) cla_8bit_simd
box 0 0 0 0

# 1. Two 4-bit CLA macros (CLA1 exactly 4 slices = 700L above CLA0)
box -62 0 -62 0; getcell cla_4bit; identify Xcla0
box -62 700 -62 700; getcell cla_4bit; identify Xcla1

# 2. Tie the two power grids together (metal2 trunk bridges, left and right)
box -55 655 -50 705; paint metal2
box 748 655 753 705; paint metal2
box -22 530 -17 830; paint metal2
box 728 530 733 830; paint metal2

# 3. Output loads: one inv_1x per sum bit in its own slice row (same orientation as the
#    CLA row, so its rails line up with the CLA rails), plus one for c8 in row 7
box 800 0 800 0; getcell inv_1x; identify Xld_s0
box 800 175 800 175; getcell inv_1x; upsidedown; move down 1l; identify Xld_s1
box 800 350 800 350; getcell inv_1x; identify Xld_s2
box 800 525 800 525; getcell inv_1x; upsidedown; move down 1l; identify Xld_s3
box 800 700 800 700; getcell inv_1x; identify Xld_s4
box 800 875 800 875; getcell inv_1x; upsidedown; move down 1l; identify Xld_s5
box 800 1050 800 1050; getcell inv_1x; identify Xld_s6
box 800 1225 800 1225; getcell inv_1x; upsidedown; move down 1l; identify Xld_s7
box 860 1225 860 1225; getcell inv_1x; upsidedown; move down 1l; identify Xld_c8

# 4. Extend each slice row's VDD/GND rails (metal1) out to the loads / gating cell
box 745 1 828 7; paint metal1
box 725 127 828 133; paint metal1
box 745 303 828 309; paint metal1
box 725 177 828 183; paint metal1
box 745 351 828 357; paint metal1
box 725 477 828 483; paint metal1
box 745 653 828 659; paint metal1
box 725 527 828 533; paint metal1
box 745 701 940 707; paint metal1
box 725 827 940 833; paint metal1
box 745 1003 828 1009; paint metal1
box 725 877 828 883; paint metal1
box 745 1051 828 1057; paint metal1
box 725 1177 828 1183; paint metal1
box 745 1353 888 1359; paint metal1
box 725 1227 888 1233; paint metal1

# 5. Sum outputs: m3 stub -> m3contact -> m2 -> m2contact -> m1 -> load input
# s0
box 765 61 781 66; paint metal3
box 776 61 781 66; paint m3contact
box 776 61 790 66; paint metal2
box 785 35 790 66; paint metal2
box 785 35 790 40; paint m2contact
box 785 35 811 40; paint metal1
# s1
box 765 265 781 270; paint metal3
box 776 265 781 270; paint m3contact
box 776 265 790 270; paint metal2
box 785 265 790 274; paint metal2
box 785 269 790 274; paint m2contact
box 785 269 811 274; paint metal1
# s2
box 765 411 781 416; paint metal3
box 776 411 781 416; paint m3contact
box 776 411 790 416; paint metal2
box 785 385 790 416; paint metal2
box 785 385 790 390; paint m2contact
box 785 385 811 390; paint metal1
# s3
box 765 615 781 620; paint metal3
box 776 615 781 620; paint m3contact
box 776 615 790 620; paint metal2
box 785 615 790 624; paint metal2
box 785 619 790 624; paint m2contact
box 785 619 811 624; paint metal1
# s4
box 765 761 781 766; paint metal3
box 776 761 781 766; paint m3contact
box 776 761 790 766; paint metal2
box 785 735 790 766; paint metal2
box 785 735 790 740; paint m2contact
box 785 735 811 740; paint metal1
# s5
box 765 965 781 970; paint metal3
box 776 965 781 970; paint m3contact
box 776 965 790 970; paint metal2
box 785 965 790 974; paint metal2
box 785 969 790 974; paint m2contact
box 785 969 811 974; paint metal1
# s6
box 765 1111 781 1116; paint metal3
box 776 1111 781 1116; paint m3contact
box 776 1111 790 1116; paint metal2
box 785 1085 790 1116; paint metal2
box 785 1085 790 1090; paint m2contact
box 785 1085 811 1090; paint metal1
# s7
box 765 1315 781 1320; paint metal3
box 776 1315 781 1320; paint m3contact
box 776 1315 790 1320; paint metal2
box 785 1315 790 1324; paint metal2
box 785 1319 790 1324; paint m2contact
box 785 1319 811 1324; paint metal1
# c8 (CLA1.c4)
box 765 1335 851 1340; paint metal3
box 846 1335 851 1340; paint m3contact
box 846 1319 851 1340; paint metal2
box 846 1319 851 1324; paint m2contact
box 846 1319 871 1324; paint metal1

# 6. Carry-gating cell in row 4, right of the s4 load
box 840 700 840 700; getcell simd_gating_cell; identify Xgating
# c4_low : CLA0.c4 m3 stub -> m3contact -> m2 column -> gating cell cout0 (m2)
box 765 635 885 640; paint metal3
box 880 635 885 640; paint m3contact
box 880 635 885 705; paint metal2
# cin1 : gating output (m1) -> m2contact -> m2 -> m3contact -> m3 -> CLA1 c0 m3 bus
box 931 745 936 750; paint metal1
box 931 745 936 750; paint m2contact
box 931 725 936 750; paint metal2
box 931 725 936 730; paint m3contact
box 633 725 936 730; paint metal3
box 840 735 851 739; paint metal1

# 7. Input pins (metal1 stubs on the left edge of each CLA pin)
box -70 25 -55 29; paint metal1
box -70 138 -55 142; paint metal1
box -70 147 -55 151; paint metal1
box -70 313 -55 317; paint metal1
box -70 322 -55 326; paint metal1
box -70 488 -55 492; paint metal1
box -70 497 -55 501; paint metal1
box -70 663 -55 667; paint metal1
box -70 672 -55 676; paint metal1
box -70 838 -55 842; paint metal1
box -70 847 -55 851; paint metal1
box -70 1013 -55 1017; paint metal1
box -70 1022 -55 1026; paint metal1
box -70 1188 -55 1192; paint metal1
box -70 1197 -55 1201; paint metal1
box -70 1363 -55 1367; paint metal1
box -70 1372 -55 1376; paint metal1

# 8. Pin labels
box -68 27 -68 27; label cin0
box -68 140 -68 140; label a0
box -68 149 -68 149; label b0
box -68 315 -68 315; label a1
box -68 324 -68 324; label b1
box -68 490 -68 490; label a2
box -68 499 -68 499; label b2
box -68 665 -68 665; label a3
box -68 674 -68 674; label b3
box -68 840 -68 840; label a4
box -68 849 -68 849; label b4
box -68 1015 -68 1015; label a5
box -68 1024 -68 1024; label b5
box -68 1190 -68 1190; label a6
box -68 1199 -68 1199; label b6
box -68 1365 -68 1365; label a7
box -68 1374 -68 1374; label b7
box 770 63 770 63; label s0
box 770 267 770 267; label s1
box 770 413 770 413; label s2
box 770 617 770 617; label s3
box 770 763 770 763; label s4
box 770 967 770 967; label s5
box 770 1113 770 1113; label s6
box 770 1317 770 1317; label s7
box 790 1337 790 1337; label c8
box -20 680 -20 680; label vdd
box -53 680 -53 680; label gnd
box 850 637 850 637; label c4_low
box 842 737 842 737; label simd_mode

box -80 -10 950 1400
expand
view
drc check
drc catchup
save cla_8bit_simd.mag
