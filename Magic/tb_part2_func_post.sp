* Part-II Q1 & Q3: Full Functional Verification of SIMD-Reconfigurable 8-Bit CLA
.include TSMC_180nm.txt
.include cla_8bit_simd_post.sp

.param SUPPLY = 1.8
.param TRF    = 30p

.global gnd vdd
Vdd vdd gnd 'SUPPLY'

* 6 Exhaustive Test Cases (Every input a7..0, b7..0, cin0, simd_mode & output s7..0, c4_low, c8 toggles):
*  0-2ns  (MODE=0, Cin=0): 0x15 + 0x22 = 0x37  (c4_low=0, s[3:0]=0111, s[7:4]=0011, c8=0)
*  2-4ns  (MODE=0, Cin=0): 0x1F + 0x01 = 0x20  (c4_low=1 propagates -> s[3:0]=0000, s[7:4]=0010, c8=0)
*  4-6ns  (MODE=1, Cin=0): 0x1F + 0x01         (c4_low=1 blocked    -> s[3:0]=0000, s[7:4]=0001, c8=0)
*  6-8ns  (MODE=1, Cin=0): 0x79 + 0xD8         (low: 9+8=1, c4_low=1 blocked; high: 7+D=4, c8=1)
*  8-10ns (MODE=0, Cin=1): 0xFF + 0x00 + 1     (full 8-bit carry chain -> s[7:0]=0000_0000, c4_low=1, c8=1)
* 10-12ns (MODE=0, Cin=0): 0xC3 + 0x3C = 0xFF  (all sum bits HIGH -> s[7:0]=1111_1111, c4_low=0, c8=0)

Vmode simd_mode gnd PWL(0 0  4n 0 {4n+TRF} {SUPPLY}  8n {SUPPLY} {8n+TRF} 0)
Vcin  cin0      gnd PWL(0 0  8n 0 {8n+TRF} {SUPPLY}  10n {SUPPLY} {10n+TRF} 0)

* Input A[7:0]: 0x15 -> 0x1F -> 0x1F -> 0x79 -> 0xFF -> 0xC3
Va7 a7 gnd PWL(0 0  8n 0 {8n+TRF} {SUPPLY})
Va6 a6 gnd PWL(0 0  6n 0 {6n+TRF} {SUPPLY})
Va5 a5 gnd PWL(0 0  6n 0 {6n+TRF} {SUPPLY}  10n {SUPPLY} {10n+TRF} 0)
Va4 a4 gnd PWL(0 {SUPPLY}  10n {SUPPLY} {10n+TRF} 0)
Va3 a3 gnd PWL(0 0  2n 0 {2n+TRF} {SUPPLY}  10n {SUPPLY} {10n+TRF} 0)
Va2 a2 gnd PWL(0 {SUPPLY}  6n {SUPPLY} {6n+TRF} 0  8n 0 {8n+TRF} {SUPPLY}  10n {SUPPLY} {10n+TRF} 0)
Va1 a1 gnd PWL(0 0  2n 0 {2n+TRF} {SUPPLY}  6n {SUPPLY} {6n+TRF} 0  8n 0 {8n+TRF} {SUPPLY})
Va0 a0 gnd 'SUPPLY'

* Input B[7:0]: 0x22 -> 0x01 -> 0x01 -> 0xD8 -> 0x00 -> 0x3C
Vb7 b7 gnd PWL(0 0  6n 0 {6n+TRF} {SUPPLY}  8n {SUPPLY} {8n+TRF} 0)
Vb6 b6 gnd PWL(0 0  6n 0 {6n+TRF} {SUPPLY}  8n {SUPPLY} {8n+TRF} 0)
Vb5 b5 gnd PWL(0 {SUPPLY}  2n {SUPPLY} {2n+TRF} 0  10n 0 {10n+TRF} {SUPPLY})
Vb4 b4 gnd PWL(0 0  6n 0 {6n+TRF} {SUPPLY}  8n {SUPPLY} {8n+TRF} 0  10n 0 {10n+TRF} {SUPPLY})
Vb3 b3 gnd PWL(0 0  6n 0 {6n+TRF} {SUPPLY}  8n {SUPPLY} {8n+TRF} 0  10n 0 {10n+TRF} {SUPPLY})
Vb2 b2 gnd PWL(0 0  10n 0 {10n+TRF} {SUPPLY})
Vb1 b1 gnd PWL(0 {SUPPLY}  2n {SUPPLY} {2n+TRF} 0)
Vb0 b0 gnd PWL(0 0  2n 0 {2n+TRF} {SUPPLY}  6n {SUPPLY} {6n+TRF} 0)

Xsimd s0 s1 s2 s3 s4 s5 s6 s7 c8 c4_low
+ a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode vdd gnd cla_8bit_simd

.tran 1p 12n

.control
run
set color0=white
set color1=black
set hcopypscolor=1

set curplottitle="Sagan Krishna Gupta-2025102102-Part2-Q1-PostLayout-SIMD-Functional-Low"
plot v(simd_mode) v(cin0)+2 v(c4_low)+4 v(s0)+6 v(s1)+8 v(s2)+10 v(s3)+12
hardcopy part2_post_func_low.eps v(simd_mode) v(cin0)+2 v(c4_low)+4 v(s0)+6 v(s1)+8 v(s2)+10 v(s3)+12

set curplottitle="Sagan Krishna Gupta-2025102102-Part2-Q1-PostLayout-SIMD-Functional-High"
plot v(simd_mode) v(s4)+2 v(s5)+4 v(s6)+6 v(s7)+8 v(c8)+10
hardcopy part2_post_func_high.eps v(simd_mode) v(s4)+2 v(s5)+4 v(s6)+6 v(s7)+8 v(c8)+10
.endc
.end
