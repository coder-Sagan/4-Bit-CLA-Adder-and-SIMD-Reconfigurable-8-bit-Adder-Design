* Part-II: Hierarchical Carry-Gating Cell, Baseline 8-Bit CLA & SIMD 8-Bit CLA

.include cla_or.sp

* 1. Carry-Gating Cell: cin1 = cout0 AND (NOT simd_mode)
*    Built hierarchically from Part-I leaf cells (inv_1x + nand2 + inv_2x)
*    Xinv_out is sized at 2X (40L/20L) to drive Xcla1's ~340L cin1 fanout
.subckt simd_gating_cell cin1 cout0 simd_mode vdd_node gnd_node
    Xinv_ctrl simd_b simd_mode       vdd_node gnd_node inv_cell WI={minW}
    Xnand     cin1_b cout0    simd_b vdd_node gnd_node nand2    WI={minW}
    Xinv_out  cin1   cin1_b          vdd_node gnd_node inv_cell WI={2*minW}
.ends simd_gating_cell


* 2. Baseline Direct 8-Bit CLA (Cout0 wired directly to Cin1)
.subckt cla_8bit_baseline s0 s1 s2 s3 s4 s5 s6 s7 c8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 vdd gnd
    * Lower 4-bit CLA (Bits 3:0)
    Xcla0 s0 s1 s2 s3 c4_inter a0 a1 a2 a3 b0 b1 b2 b3 cin0 vdd gnd cla_4bit

    * Upper 4-bit CLA (Bits 7:4)
    Xcla1 s4 s5 s6 s7 c8 a4 a5 a6 a7 b4 b5 b6 b7 c4_inter vdd gnd cla_4bit

    * Required 20L/10L Output Inverter Loads (WI = minW = 10*LAMBDA)
    Xld_s0 s0_ld s0 vdd gnd inv_cell WI={minW}
    Xld_s1 s1_ld s1 vdd gnd inv_cell WI={minW}
    Xld_s2 s2_ld s2 vdd gnd inv_cell WI={minW}
    Xld_s3 s3_ld s3 vdd gnd inv_cell WI={minW}
    Xld_s4 s4_ld s4 vdd gnd inv_cell WI={minW}
    Xld_s5 s5_ld s5 vdd gnd inv_cell WI={minW}
    Xld_s6 s6_ld s6 vdd gnd inv_cell WI={minW}
    Xld_s7 s7_ld s7 vdd gnd inv_cell WI={minW}
    Xld_c8 c8_ld c8 vdd gnd inv_cell WI={minW}
.ends cla_8bit_baseline


* 3. SIMD-Reconfigurable 8-Bit CLA (Carry-Gating Cell between CLA0 and CLA1)
.subckt cla_8bit_simd s0 s1 s2 s3 s4 s5 s6 s7 c8 c4_low a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode vdd gnd
    * Lower 4-bit CLA (Bits 3:0)
    Xcla0 s0 s1 s2 s3 c4_low a0 a1 a2 a3 b0 b1 b2 b3 cin0 vdd gnd cla_4bit

    * Inter-Block Carry-Gating Cell
    Xgating cin1 c4_low simd_mode vdd gnd simd_gating_cell

    * Upper 4-bit CLA (Bits 7:4)
    Xcla1 s4 s5 s6 s7 c8 a4 a5 a6 a7 b4 b5 b6 b7 cin1 vdd gnd cla_4bit

    * Required 20L/10L Output Inverter Loads (WI = minW = 10*LAMBDA)
    Xld_s0 s0_ld s0 vdd gnd inv_cell WI={minW}
    Xld_s1 s1_ld s1 vdd gnd inv_cell WI={minW}
    Xld_s2 s2_ld s2 vdd gnd inv_cell WI={minW}
    Xld_s3 s3_ld s3 vdd gnd inv_cell WI={minW}
    Xld_s4 s4_ld s4 vdd gnd inv_cell WI={minW}
    Xld_s5 s5_ld s5 vdd gnd inv_cell WI={minW}
    Xld_s6 s6_ld s6 vdd gnd inv_cell WI={minW}
    Xld_s7 s7_ld s7 vdd gnd inv_cell WI={minW}
    Xld_c8 c8_ld c8 vdd gnd inv_cell WI={minW}
.ends cla_8bit_simd
