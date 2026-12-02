* Part-I Post-Layout Simulation Testbench (Pipelined 4-Bit CLA)
* (180nm CMOS, VDD = 1.8V, LAMBDA = 0.09u)

.include TSMC_180nm.txt
.include part1_full_cla.spice

.param SUPPLY = 1.8
.param TCLK   = 0.52n
.param TRF    = 30p
.param THIGH  = {0.5*TCLK - TRF}

* Input switching timestamps (mid-LOW clock phase = 0.5*TCLK setup margin)
.param t1 = {1.5*TCLK}
.param t2 = {2.5*TCLK}
.param t3 = {3.5*TCLK}
.param t4 = {4.5*TCLK}
.param t5 = {5.5*TCLK}
.param t6 = {6.5*TCLK}
.param t7 = {7.5*TCLK}

.global gnd vdd
Vdd vdd gnd 'SUPPLY'

* 1. Clock & 8 Representative Test Vectors (Drives extracted top-level pins directly)
Vclk clk gnd pulse 0 'SUPPLY' {TCLK} 'TRF' 'TRF' 'THIGH' 'TCLK'

* Input A[3:0]
Va3 a3 gnd PWL(0n 0  {t2} 0  {t2+TRF} {SUPPLY}  {t7} {SUPPLY}  {t7+TRF} 0)
Va2 a2 gnd PWL(0n 0  {t1} 0  {t1+TRF} {SUPPLY}  {t7} {SUPPLY}  {t7+TRF} 0)
Va1 a1 gnd PWL(0n 0  {t2} 0  {t2+TRF} {SUPPLY})
Va0 a0 gnd PWL(0n 0  {t1} 0  {t1+TRF} {SUPPLY})

* Input B[3:0]
Vb3 b3 gnd PWL(0n 0  {t1} 0  {t1+TRF} {SUPPLY}  {t2} {SUPPLY}  {t2+TRF} 0  {t5} 0  {t5+TRF} {SUPPLY}  {t7} {SUPPLY}  {t7+TRF} 0)
Vb2 b2 gnd PWL(0n 0  {t5} 0  {t5+TRF} {SUPPLY})
Vb1 b1 gnd PWL(0n 0  {t1} 0  {t1+TRF} {SUPPLY}  {t2} {SUPPLY}  {t2+TRF} 0  {t5} 0  {t5+TRF} {SUPPLY}  {t7} {SUPPLY}  {t7+TRF} 0)
Vb0 b0 gnd PWL(0n 0  {t5} 0  {t5+TRF} {SUPPLY})

* Input Cin
Vcin cin gnd PWL(0n 0  {t3} 0  {t3+TRF} {SUPPLY}  {t4} {SUPPLY}  {t4+TRF} 0  {t6} 0  {t6+TRF} {SUPPLY})

.tran 1p {9.6*TCLK}

* 2. Post-Layout Timing, Pass/Fail Latch Checks & Power Measurements
* Note: Extracted internal CLA nodes are named Xcla/c0, Xcla/s3, and Xcla/c4
.measure tran tpd_cla_hl  TRIG v(Xcla/c0) VAL='SUPPLY/2' RISE=1 TD={3.8*TCLK} TARG v(Xcla/s3) VAL='SUPPLY/2' FALL=1 TD={3.8*TCLK}
.measure tran tpd_cla_lh  TRIG v(Xcla/c0) VAL='SUPPLY/2' FALL=1 TD={4.8*TCLK} TARG v(Xcla/s3) VAL='SUPPLY/2' RISE=1 TD={4.8*TCLK}
.measure tran tpd_c4_lh   TRIG v(Xcla/c0) VAL='SUPPLY/2' RISE=1 TD={3.8*TCLK} TARG v(Xcla/c4) VAL='SUPPLY/2' RISE=1 TD={3.8*TCLK}
.measure tran tpd_c4_hl   TRIG v(Xcla/c0) VAL='SUPPLY/2' FALL=1 TD={4.8*TCLK} TARG v(Xcla/c4) VAL='SUPPLY/2' FALL=1 TD={4.8*TCLK}
.measure tran tpd_cla_max param='max(max(tpd_cla_hl, tpd_cla_lh), max(tpd_c4_lh, tpd_c4_hl))'

.measure tran tpath_hl    TRIG v(clk) VAL='SUPPLY/2' RISE=1 TD={3.8*TCLK} TARG v(Xcla/s3) VAL='SUPPLY/2' FALL=1 TD={3.8*TCLK}
.measure tran tpath_lh    TRIG v(clk) VAL='SUPPLY/2' RISE=1 TD={4.8*TCLK} TARG v(Xcla/s3) VAL='SUPPLY/2' RISE=1 TD={4.8*TCLK}
.measure tran tpath_max   param='max(tpath_hl, tpath_lh)'

* Automated Pass/Fail Latch Checks:
* check_v4_s3 must be ~0.0V (15+0+1 = 1_0000); check_v5_s3 must be ~1.8V (15+0+0 = 0_1111)
.measure tran check_v4_s3 FIND v(sum3) AT={5.4*TCLK}
.measure tran check_v5_s3 FIND v(sum3) AT={6.4*TCLK}

* Average Dynamic Power & PDP over 8 active clock cycles (1*TCLK to 9*TCLK)
.measure tran i_vdd_avg AVG vdd#branch FROM={1.0*TCLK} TO={9.0*TCLK}
.measure tran p_avg     param='-SUPPLY * i_vdd_avg'
.measure tran pdp       param='p_avg * tpd_cla_max'

.control
run
set color0=white
set color1=black
set hcopypscolor=1

set curplottitle="Sagan Krishna Gupta-2025102102-Part1-PostLayout-CLA-Outputs"
plot v(clk) v(sum0)+2 v(sum1)+4 v(sum2)+6 v(sum3)+8 v(cout)+10
hardcopy part1_postlayout_outputs.eps v(clk) v(sum0)+2 v(sum1)+4 v(sum2)+6 v(sum3)+8 v(cout)+10

set curplottitle="Sagan Krishna Gupta-2025102102-Part1-PostLayout-CLA-Inputs"
plot v(clk) v(a0)+2 v(b0)+4 v(cin)+6
hardcopy part1_postlayout_inputs.eps v(clk) v(a0)+2 v(b0)+4 v(cin)+6
.endc
.end
