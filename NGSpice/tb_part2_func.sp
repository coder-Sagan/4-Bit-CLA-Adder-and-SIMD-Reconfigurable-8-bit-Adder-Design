* Part-II Q1 & Q3: Clean Functional Verification of SIMD-Reconfigurable 8-Bit CLA
.include TSMC_180nm.txt
.include simd_cla8.sp

.param SUPPLY = 1.8
.param TRF    = 30p

.global gnd vdd
Vdd vdd gnd 'SUPPLY'

* Test Cases:
* 0-2ns (MODE=0): 0x15 + 0x22 = 0x37 (c4_low=0, s[3:0]=0111, s[7:4]=0011)
* 2-4ns (MODE=0): 0x1F + 0x01 = 0x20 (c4_low=1 propagates -> s[3:0]=0000, s[7:4]=0010)
* 4-6ns (MODE=1): 0x1F + 0x01        (same inputs, MODE->1 blocks carry -> s[3:0]=0000, s[7:4]=0001)
* 6-8ns (MODE=1): 0x39 + 0x28        (lower: 0x9+0x8=0x1, c4_low=1; upper: 0x3+0x2=0x5)

Vmode simd_mode gnd PWL(0 0  3.8n 0  {3.8n+TRF} {SUPPLY})

* Input A[7:0]: 0x15 -> 0x1F -> 0x1F -> 0x39
Va7 a7 gnd 0
Va6 a6 gnd 0
Va5 a5 gnd PWL(0 0  6n 0  {6n+TRF} {SUPPLY})
Va4 a4 gnd 'SUPPLY'
Va3 a3 gnd PWL(0 0  2n 0  {2n+TRF} {SUPPLY})
Va2 a2 gnd PWL(0 {SUPPLY}  6n {SUPPLY}  {6n+TRF} 0)
Va1 a1 gnd PWL(0 0  2n 0  {2n+TRF} {SUPPLY}  6n {SUPPLY}  {6n+TRF} 0)
Va0 a0 gnd 'SUPPLY'

* Input B[7:0]: 0x22 -> 0x01 -> 0x01 -> 0x28
Vb7 b7 gnd 0
Vb6 b6 gnd 0
Vb5 b5 gnd PWL(0 {SUPPLY}  2n {SUPPLY}  {2n+TRF} 0  6n 0  {6n+TRF} {SUPPLY})
Vb4 b4 gnd 0
Vb3 b3 gnd PWL(0 0  6n 0  {6n+TRF} {SUPPLY})
Vb2 b2 gnd 0
Vb1 b1 gnd PWL(0 {SUPPLY}  2n {SUPPLY}  {2n+TRF} 0)
Vb0 b0 gnd PWL(0 0  2n 0  {2n+TRF} {SUPPLY}  6n {SUPPLY}  {6n+TRF} 0)

Vcin cin0 gnd 0

Xsimd s0 s1 s2 s3 s4 s5 s6 s7 c8 c4_low
+ a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode vdd gnd cla_8bit_simd

.tran 1p 8n

.control
run
set color0=white
set color1=black
set hcopypscolor=1

set curplottitle="Sagan Krishna Gupta-2025102102-Part2-Q1-SIMD-Functional-Low"
plot v(simd_mode) v(c4_low)+2 v(s0)+4 v(s1)+6 v(s2)+8 v(s3)+10
hardcopy part2_func_low.eps v(simd_mode) v(c4_low)+2 v(s0)+4 v(s1)+6 v(s2)+8 v(s3)+10

set curplottitle="Sagan Krishna Gupta-2025102102-Part2-Q1-SIMD-Functional-High"
plot v(simd_mode) v(s4)+2 v(s5)+4 v(s6)+6 v(s7)+8 v(c8)+10
hardcopy part2_func_high.eps v(simd_mode) v(s4)+2 v(s5)+4 v(s6)+6 v(s7)+8 v(c8)+10
.endc
.end
