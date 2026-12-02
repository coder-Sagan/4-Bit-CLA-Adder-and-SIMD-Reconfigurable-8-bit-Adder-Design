* Part-II Q4(b) & Q4(c): 10-Cycle Power Penalty & EDP at f_max
.include TSMC_180nm.txt
.include cla_8bit_baseline_post.sp
.include cla_8bit_simd_post.sp

.param SUPPLY = 1.8
.param TRF    = 30p

* Update TPD_*_VAL from tb_part2_delay.sp (and post-layout values after extraction)
.param TSETUP       = 74p
.param THOLD        = 0p
.param TPD_BASE_VAL = 0.46242n
.param TPD_M0_VAL   = 0.50494n
.param TPD_M1_VAL   = 0.43965n
.param TCLK         = {TPD_M0_VAL + TSETUP + THOLD}

.global gnd
Vdd_base vdd_base gnd 'SUPPLY'
Vdd_m0   vdd_m0   gnd 'SUPPLY'
Vdd_m1   vdd_m1   gnd 'SUPPLY'

Vmode0 mode0 gnd 0
Vmode1 mode1 gnd 'SUPPLY'

* 10 Active Switching Cycles (1*TCLK to 11*TCLK) — Identical across all 3 circuits
* Guaranteed full-rail settling at f_max with 6 full inter-block carry (c4_low) toggles:
*  Init (0..1T):  A=0x00, B=0x00, Cin=0 -> S=0x00
*  Cyc 1 (1T):    A=0xFF, B=0x00, Cin=0 -> S=0xFF (c4=0)
*  Cyc 2 (2T):    A=0xFF, B=0x00, Cin=1 -> S=0x00 (c4=1, full 8-bit carry ripple)
*  Cyc 3 (3T):    A=0xFF, B=0x00, Cin=0 -> S=0xFF (c4=0, full 8-bit carry ripple)
*  Cyc 4 (4T):    A=0xFF, B=0x00, Cin=1 -> S=0x00 (c4=1, full 8-bit carry ripple)
*  Cyc 5 (5T):    A=0x0F, B=0xF0, Cin=0 -> S=0xFF (c4=0, complementary nibble swap)
*  Cyc 6 (6T):    A=0x0F, B=0xF0, Cin=1 -> S=0x00 (c4=1, full 8-bit carry ripple)
*  Cyc 7 (7T):    A=0x0F, B=0xF0, Cin=0 -> S=0xFF (c4=0, full 8-bit carry ripple)
*  Cyc 8 (8T):    A=0xAA, B=0x55, Cin=0 -> S=0xFF (c4=0, alternating bit toggle)
*  Cyc 9 (9T):    A=0xAA, B=0x55, Cin=1 -> S=0x00 (c4=1, full 8-bit carry ripple)
*  Cyc 10 (10T):  A=0xAA, B=0x55, Cin=0 -> S=0xFF (c4=0, full 8-bit carry ripple)

* Input A[7:0]: 0x00 -> (1T) 0xFF -> (5T) 0x0F -> (8T) 0xAA
Va7 a7 gnd PWL(0 0  {1*TCLK} 0 {1*TCLK+TRF} {SUPPLY}  {5*TCLK} {SUPPLY} {5*TCLK+TRF} 0  {8*TCLK} 0 {8*TCLK+TRF} {SUPPLY})
Va6 a6 gnd PWL(0 0  {1*TCLK} 0 {1*TCLK+TRF} {SUPPLY}  {5*TCLK} {SUPPLY} {5*TCLK+TRF} 0)
Va5 a5 gnd PWL(0 0  {1*TCLK} 0 {1*TCLK+TRF} {SUPPLY}  {5*TCLK} {SUPPLY} {5*TCLK+TRF} 0  {8*TCLK} 0 {8*TCLK+TRF} {SUPPLY})
Va4 a4 gnd PWL(0 0  {1*TCLK} 0 {1*TCLK+TRF} {SUPPLY}  {5*TCLK} {SUPPLY} {5*TCLK+TRF} 0)
Va3 a3 gnd PWL(0 0  {1*TCLK} 0 {1*TCLK+TRF} {SUPPLY})
Va2 a2 gnd PWL(0 0  {1*TCLK} 0 {1*TCLK+TRF} {SUPPLY}  {8*TCLK} {SUPPLY} {8*TCLK+TRF} 0)
Va1 a1 gnd PWL(0 0  {1*TCLK} 0 {1*TCLK+TRF} {SUPPLY})
Va0 a0 gnd PWL(0 0  {1*TCLK} 0 {1*TCLK+TRF} {SUPPLY}  {8*TCLK} {SUPPLY} {8*TCLK+TRF} 0)

* Input B[7:0]: 0x00 -> (5T) 0xF0 -> (8T) 0x55
Vb7 b7 gnd PWL(0 0  {5*TCLK} 0 {5*TCLK+TRF} {SUPPLY}  {8*TCLK} {SUPPLY} {8*TCLK+TRF} 0)
Vb6 b6 gnd PWL(0 0  {5*TCLK} 0 {5*TCLK+TRF} {SUPPLY})
Vb5 b5 gnd PWL(0 0  {5*TCLK} 0 {5*TCLK+TRF} {SUPPLY}  {8*TCLK} {SUPPLY} {8*TCLK+TRF} 0)
Vb4 b4 gnd PWL(0 0  {5*TCLK} 0 {5*TCLK+TRF} {SUPPLY})
Vb3 b3 gnd 0
Vb2 b2 gnd PWL(0 0  {8*TCLK} 0 {8*TCLK+TRF} {SUPPLY})
Vb1 b1 gnd 0
Vb0 b0 gnd PWL(0 0  {8*TCLK} 0 {8*TCLK+TRF} {SUPPLY})

* Input Cin0
Vcin cin0 gnd PWL(0 0
+ {2*TCLK} 0 {2*TCLK+TRF} {SUPPLY}
+ {3*TCLK} {SUPPLY} {3*TCLK+TRF} 0
+ {4*TCLK} 0 {4*TCLK+TRF} {SUPPLY}
+ {5*TCLK} {SUPPLY} {5*TCLK+TRF} 0
+ {6*TCLK} 0 {6*TCLK+TRF} {SUPPLY}
+ {7*TCLK} {SUPPLY} {7*TCLK+TRF} 0
+ {9*TCLK} 0 {9*TCLK+TRF} {SUPPLY}
+ {10*TCLK} {SUPPLY} {10*TCLK+TRF} 0)

* Instantiate all three circuits on isolated 1.8V supplies
Xbase sb0 sb1 sb2 sb3 sb4 sb5 sb6 sb7 cb8
+ a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 vdd_base gnd cla_8bit_baseline

Xsimd0 s0_m0 s1_m0 s2_m0 s3_m0 s4_m0 s5_m0 s6_m0 s7_m0 c8_m0 c4_m0
+ a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 mode0 vdd_m0 gnd cla_8bit_simd

Xsimd1 s0_m1 s1_m1 s2_m1 s3_m1 s4_m1 s5_m1 s6_m1 s7_m1 c8_m1 c4_m1
+ a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 mode1 vdd_m1 gnd cla_8bit_simd

.tran 1p {11.5*TCLK}

* 10-Cycle Average Dynamic Power (1*TCLK to 11*TCLK)
.measure tran ibase_avg AVG vdd_base#branch FROM={1.0*TCLK} TO={11.0*TCLK}
.measure tran im0_avg   AVG vdd_m0#branch   FROM={1.0*TCLK} TO={11.0*TCLK}
.measure tran im1_avg   AVG vdd_m1#branch   FROM={1.0*TCLK} TO={11.0*TCLK}

.measure tran p_base        param='-SUPPLY * ibase_avg'
.measure tran p_simd_m0     param='-SUPPLY * im0_avg'
.measure tran p_simd_m1     param='-SUPPLY * im1_avg'
.measure tran power_pen_pct param='((p_simd_m0 - p_base) / p_base) * 100'

* Energy-Delay Product: EDP = P_avg * tpd^2
.measure tran edp_base      param='p_base * TPD_BASE_VAL * TPD_BASE_VAL'
.measure tran edp_simd_m0   param='p_simd_m0 * TPD_M0_VAL * TPD_M0_VAL'
.measure tran edp_simd_m1   param='p_simd_m1 * TPD_M1_VAL * TPD_M1_VAL'

.control
run
set color0=white
set color1=black
set hcopypscolor=1

* 1. Separate Supply Currents
set curplottitle="Sagan Krishna Gupta-2025102102-Part2-Q4b-PostLayout-10Cycle-Supply-Currents"
plot (-vdd_base#branch) (-vdd_m0#branch) (-vdd_m1#branch)
hardcopy part2_post_power_currents.eps (-vdd_base#branch) (-vdd_m0#branch) (-vdd_m1#branch)

* 2. Verify SIMD Mode 0 Outputs (s0_m0..s7_m0, c8_m0) at f_max
set curplottitle="Sagan Krishna Gupta-2025102102-Part2-Q4b-PostLayout-Mode0-Outputs-at-fmax"
plot v(s0_m0) v(s1_m0)+2 v(s2_m0)+4 v(s3_m0)+6 v(s4_m0)+8 v(s5_m0)+10 v(s6_m0)+12 v(s7_m0)+14 v(c8_m0)+16
hardcopy part2_post_power_out_m0.eps v(s0_m0) v(s1_m0)+2 v(s2_m0)+4 v(s3_m0)+6 v(s4_m0)+8 v(s5_m0)+10 v(s6_m0)+12 v(s7_m0)+14 v(c8_m0)+16

* 3. Verify SIMD Mode 1 Outputs (s0_m1..s7_m1, c8_m1) at f_max
set curplottitle="Sagan Krishna Gupta-2025102102-Part2-Q4b-PostLayout-Mode1-Outputs-at-fmax"
plot v(s0_m1) v(s1_m1)+2 v(s2_m1)+4 v(s3_m1)+6 v(s4_m1)+8 v(s5_m1)+10 v(s6_m1)+12 v(s7_m1)+14 v(c8_m1)+16
hardcopy part2_post_power_out_m1.eps v(s0_m1) v(s1_m1)+2 v(s2_m1)+4 v(s3_m1)+6 v(s4_m1)+8 v(s5_m1)+10 v(s6_m1)+12 v(s7_m1)+14 v(c8_m1)+16
.endc
.end
