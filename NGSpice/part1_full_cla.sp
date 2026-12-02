* Part-I Complete Pipelined 4-Bit CLA Circuit (Questions 6, 10 & 11)
* (180nm CMOS, VDD = 1.8V, LAMBDA = 0.09u)

.include TSMC_180nm.txt
.include cla_or.sp
.include dff.sp

.param SUPPLY = 1.8
.param TCLK   = 0.60n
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

* 1. Top-Level Pipelined 4-Bit CLA Subcircuit
.subckt cla_4bit_top sum0 sum1 sum2 sum3 cout a0 a1 a2 a3 b0 b1 b2 b3 cin clk vdd gnd

    * Input Register Bank (9x TSPC DFFs: A[3:0], B[3:0], Cin)
    Xdff_a0 a0_reg a0 clk vdd gnd tspc_dff
    Xdff_a1 a1_reg a1 clk vdd gnd tspc_dff
    Xdff_a2 a2_reg a2 clk vdd gnd tspc_dff
    Xdff_a3 a3_reg a3 clk vdd gnd tspc_dff

    Xdff_b0 b0_reg b0 clk vdd gnd tspc_dff
    Xdff_b1 b1_reg b1 clk vdd gnd tspc_dff
    Xdff_b2 b2_reg b2 clk vdd gnd tspc_dff
    Xdff_b3 b3_reg b3 clk vdd gnd tspc_dff

    Xdff_cin c0_reg cin clk vdd gnd tspc_dff

    * 4-Bit Carry Look-Ahead Adder Core
    Xcla s0_comb s1_comb s2_comb s3_comb c4_comb
    + a0_reg a1_reg a2_reg a3_reg b0_reg b1_reg b2_reg b3_reg c0_reg vdd gnd cla_4bit

    * Output Register Bank (5x TSPC DFFs: Sum[3:0], Cout)
    Xdff_s0 sum0 s0_comb clk vdd gnd tspc_dff
    Xdff_s1 sum1 s1_comb clk vdd gnd tspc_dff
    Xdff_s2 sum2 s2_comb clk vdd gnd tspc_dff
    Xdff_s3 sum3 s3_comb clk vdd gnd tspc_dff
    Xdff_c4 cout c4_comb clk vdd gnd tspc_dff

.ends cla_4bit_top


* 2. Clock & 8 Representative Test Vectors (Auto-scales with TCLK)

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

* 3. Instantiate Top-Level Circuit + Required 20L/10L Output Load Inverters

Xtop sum0 sum1 sum2 sum3 cout a0 a1 a2 a3 b0 b1 b2 b3 cin clk vdd gnd cla_4bit_top

Xload_s0   sum0_ld sum0 vdd gnd inv_cell WI={minW}
Xload_s1   sum1_ld sum1 vdd gnd inv_cell WI={minW}
Xload_s2   sum2_ld sum2 vdd gnd inv_cell WI={minW}
Xload_s3   sum3_ld sum3 vdd gnd inv_cell WI={minW}
Xload_cout cout_ld cout vdd gnd inv_cell WI={minW}

.tran 1p {9.6*TCLK}


* 4. Timing, Pass/Fail Latch Checks & Power Measurements

.measure tran tpd_cla_hl  TRIG v(Xtop.c0_reg) VAL='SUPPLY/2' RISE=1 TD={3.8*TCLK} TARG v(Xtop.s3_comb) VAL='SUPPLY/2' FALL=1 TD={3.8*TCLK}
.measure tran tpd_cla_lh  TRIG v(Xtop.c0_reg) VAL='SUPPLY/2' FALL=1 TD={4.8*TCLK} TARG v(Xtop.s3_comb) VAL='SUPPLY/2' RISE=1 TD={4.8*TCLK}
.measure tran tpd_cla_max param='max(tpd_cla_hl, tpd_cla_lh)'

.measure tran tpath_hl    TRIG v(clk) VAL='SUPPLY/2' RISE=1 TD={3.8*TCLK} TARG v(Xtop.s3_comb) VAL='SUPPLY/2' FALL=1 TD={3.8*TCLK}
.measure tran tpath_lh    TRIG v(clk) VAL='SUPPLY/2' RISE=1 TD={4.8*TCLK} TARG v(Xtop.s3_comb) VAL='SUPPLY/2' RISE=1 TD={4.8*TCLK}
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

set curplottitle="Sagan Krishna Gupta-2025102102-Part1-Q6-Full-CLA-Outputs"
plot v(clk) v(sum0)+2 v(sum1)+4 v(sum2)+6 v(sum3)+8 v(cout)+10
hardcopy part1_full_outputs.eps v(clk) v(sum0)+2 v(sum1)+4 v(sum2)+6 v(sum3)+8 v(cout)+10

set curplottitle="Sagan Krishna Gupta-2025102102-Part1-Q6-Full-CLA-Inputs"
plot v(clk) v(a0)+2 v(b0)+4 v(cin)+6
hardcopy part1_full_inputs.eps v(clk) v(a0)+2 v(b0)+4 v(cin)+6
.endc
.end
