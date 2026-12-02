* Part-II Q3 & Q4(a): Worst-Case Delay Comparison (Baseline vs. SIMD Mode 0 & Mode 1)
.include TSMC_180nm.txt
.include cla_8bit_baseline_post.sp
.include cla_8bit_simd_post.sp

.param SUPPLY = 1.8
.param TRF    = 30p

.global gnd vdd
Vdd vdd gnd 'SUPPLY'

Vmode0 mode0 gnd 0
Vmode1 mode1 gnd 'SUPPLY'

* 8-bit Worst-Case Carry Propagation Vector: A = 0xFF, B = 0x00, Cin0 toggles
Va7 a7 gnd 'SUPPLY'
Va6 a6 gnd 'SUPPLY'
Va5 a5 gnd 'SUPPLY'
Va4 a4 gnd 'SUPPLY'
Va3 a3 gnd 'SUPPLY'
Va2 a2 gnd 'SUPPLY'
Va1 a1 gnd 'SUPPLY'
Va0 a0 gnd 'SUPPLY'

Vb7 b7 gnd 0
Vb6 b6 gnd 0
Vb5 b5 gnd 0
Vb4 b4 gnd 0
Vb3 b3 gnd 0
Vb2 b2 gnd 0
Vb1 b1 gnd 0
Vb0 b0 gnd 0

Vcin cin0 gnd pulse 0 'SUPPLY' 1n 'TRF' 'TRF' 2n 4n

* Mode-1 Upper-Nibble Worst-Case Vector (Cin1=0 -> carry generated at bit 4: B4=1, A[7:5]=111, A4 toggles)
Vb4_m1 b4_m1 gnd 'SUPPLY'
Va4_m1 a4_m1 gnd pulse 0 'SUPPLY' 1n 'TRF' 'TRF' 2n 4n

* 1. Baseline Direct 8-bit CLA
Xbase sb0 sb1 sb2 sb3 sb4 sb5 sb6 sb7 cb8
+ a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 vdd gnd cla_8bit_baseline

* 2. SIMD 8-bit CLA in 8-bit Mode (SIMD_MODE = 0)
Xsimd0 s0_m0 s1_m0 s2_m0 s3_m0 s4_m0 s5_m0 s6_m0 s7_m0 c8_m0 c4_m0
+ a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 mode0 vdd gnd cla_8bit_simd

* 3. SIMD 8-bit CLA in Dual 4-bit Mode (SIMD_MODE = 1)
Xsimd1 s0_m1 s1_m1 s2_m1 s3_m1 s4_m1 s5_m1 s6_m1 s7_m1 c8_m1 c4_m1
+ a0 a1 a2 a3 a4_m1 a5 a6 a7 b0 b1 b2 b3 b4_m1 b5 b6 b7 cin0 mode1 vdd gnd cla_8bit_simd

.tran 1p 4.5n

* 1. Baseline Delay (Cin0 -> S7 & C8)
.measure tran tpd_base_s7_hl TRIG v(cin0) VAL='SUPPLY/2' RISE=1 TARG v(sb7) VAL='SUPPLY/2' FALL=1
.measure tran tpd_base_s7_lh TRIG v(cin0) VAL='SUPPLY/2' FALL=1 TARG v(sb7) VAL='SUPPLY/2' RISE=1
.measure tran tpd_base_c8_lh TRIG v(cin0) VAL='SUPPLY/2' RISE=1 TARG v(cb8) VAL='SUPPLY/2' RISE=1
.measure tran tpd_base_c8_hl TRIG v(cin0) VAL='SUPPLY/2' FALL=1 TARG v(cb8) VAL='SUPPLY/2' FALL=1
.measure tran tpd_base       param='max(max(tpd_base_s7_hl, tpd_base_s7_lh), max(tpd_base_c8_lh, tpd_base_c8_hl))'

* 2. SIMD Mode-0 Delay (Cin0 -> S7 & C8)
.measure tran tpd_m0_s7_hl   TRIG v(cin0) VAL='SUPPLY/2' RISE=1 TARG v(s7_m0) VAL='SUPPLY/2' FALL=1
.measure tran tpd_m0_s7_lh   TRIG v(cin0) VAL='SUPPLY/2' FALL=1 TARG v(s7_m0) VAL='SUPPLY/2' RISE=1
.measure tran tpd_m0_c8_lh   TRIG v(cin0) VAL='SUPPLY/2' RISE=1 TARG v(c8_m0) VAL='SUPPLY/2' RISE=1
.measure tran tpd_m0_c8_hl   TRIG v(cin0) VAL='SUPPLY/2' FALL=1 TARG v(c8_m0) VAL='SUPPLY/2' FALL=1
.measure tran tpd_m0         param='max(max(tpd_m0_s7_hl, tpd_m0_s7_lh), max(tpd_m0_c8_lh, tpd_m0_c8_hl))'

* 3. SIMD Mode-1 Delay (Lower nibble Cin0->S3/C4 and Upper nibble A4->S7/C8)
.measure tran tpd_m1_low_s3_hl  TRIG v(cin0)  VAL='SUPPLY/2' RISE=1 TARG v(s3_m1) VAL='SUPPLY/2' FALL=1
.measure tran tpd_m1_low_s3_lh  TRIG v(cin0)  VAL='SUPPLY/2' FALL=1 TARG v(s3_m1) VAL='SUPPLY/2' RISE=1
.measure tran tpd_m1_low_c4_lh  TRIG v(cin0)  VAL='SUPPLY/2' RISE=1 TARG v(c4_m1) VAL='SUPPLY/2' RISE=1
.measure tran tpd_m1_low_c4_hl  TRIG v(cin0)  VAL='SUPPLY/2' FALL=1 TARG v(c4_m1) VAL='SUPPLY/2' FALL=1
.measure tran tpd_m1_low        param='max(max(tpd_m1_low_s3_hl, tpd_m1_low_s3_lh), max(tpd_m1_low_c4_lh, tpd_m1_low_c4_hl))'

.measure tran tpd_m1_high_s7_hl TRIG v(a4_m1) VAL='SUPPLY/2' RISE=1 TARG v(s7_m1) VAL='SUPPLY/2' FALL=1
.measure tran tpd_m1_high_s7_lh TRIG v(a4_m1) VAL='SUPPLY/2' FALL=1 TARG v(s7_m1) VAL='SUPPLY/2' RISE=1
.measure tran tpd_m1_high_c8_lh TRIG v(a4_m1) VAL='SUPPLY/2' RISE=1 TARG v(c8_m1) VAL='SUPPLY/2' RISE=1
.measure tran tpd_m1_high_c8_hl TRIG v(a4_m1) VAL='SUPPLY/2' FALL=1 TARG v(c8_m1) VAL='SUPPLY/2' FALL=1
.measure tran tpd_m1_high       param='max(max(tpd_m1_high_s7_hl, tpd_m1_high_s7_lh), max(tpd_m1_high_c8_lh, tpd_m1_high_c8_hl))'

.measure tran tpd_m1            param='max(tpd_m1_low, tpd_m1_high)'

* 4. Delay Penalty (Q4a specific Cin0 0->1 to S7 AND overall worst-case max)
.measure tran delta_tpd_rise     param='tpd_m0_s7_hl - tpd_base_s7_hl'
.measure tran delay_pen_rise_pct param='((tpd_m0_s7_hl - tpd_base_s7_hl) / tpd_base_s7_hl) * 100'
.measure tran delta_tpd_max      param='tpd_m0 - tpd_base'
.measure tran delay_pen_max_pct  param='((tpd_m0 - tpd_base) / tpd_base) * 100'

.control
run
set color0=white
set color1=black
set hcopypscolor=1

set curplottitle="Sagan Krishna Gupta-2025102102-Part2-Q4a-PostLayout-Delay-Comparison"
plot v(cin0) v(sb7)+2 v(s7_m0)+4 v(s7_m1)+6 v(c4_m0)+8 v(c4_m1)+10
hardcopy part2_post_delay_comparison.eps v(cin0) v(sb7)+2 v(s7_m0)+4 v(s7_m1)+6 v(c4_m0)+8 v(c4_m1)+10
.endc
.end
