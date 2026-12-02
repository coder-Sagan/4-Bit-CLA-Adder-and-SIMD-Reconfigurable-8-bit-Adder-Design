* VLSI Design Course Project - Part-I Q6, Q9, Q10, Q11: Full CLA, Delay, fmax & Power
* Author: Sagan Krishna Gupta (2025102102)

.include TSMC_180nm.txt
.param SUPPLY = 1.8
.param LAMBDA = 0.09u
.global gnd vdd

VDD vdd gnd 'SUPPLY'
VDD_REG vdd_reg gnd 'SUPPLY'
.include part1_lib.sp

*======================================================================
* PART A: Question 9, 10, 11 Setup (A=1111, B=0000, C0 toggling)
*======================================================================
Va0 a0 gnd dc 'SUPPLY'
Va1 a1 gnd dc 'SUPPLY'
Va2 a2 gnd dc 'SUPPLY'
Va3 a3 gnd dc 'SUPPLY'

Vb0 b0 gnd dc 0
Vb1 b1 gnd dc 0
Vb2 b2 gnd dc 0
Vb3 b3 gnd dc 0

* Toggle C0: 0 -> 1 at 1ns, 1 -> 0 at 3ns (Period = 4ns)
Vc0 c0 gnd pulse 0 'SUPPLY' 1ns 50ps 50ps 2ns 4ns

Xcla s0 s1 s2 s3 c4 a0 a1 a2 a3 b0 b1 b2 b3 c0 vdd gnd cla_adder_4bit

* Required 20*lambda / 10*lambda Load Inverters on all outputs
Xload_s0 s0_l s0 vdd gnd inv wp={20*LAMBDA} wn={10*LAMBDA}
Xload_s1 s1_l s1 vdd gnd inv wp={20*LAMBDA} wn={10*LAMBDA}
Xload_s2 s2_l s2 vdd gnd inv wp={20*LAMBDA} wn={10*LAMBDA}
Xload_s3 s3_l s3 vdd gnd inv wp={20*LAMBDA} wn={10*LAMBDA}
Xload_c4 c4_l c4 vdd gnd inv wp={20*LAMBDA} wn={10*LAMBDA}

*======================================================================
* PART B: Question 6 Full Registered Circuit (Fig. 1(i) with Input/Output D-FFs)
*======================================================================
* Clock rising edges at:
*   0.5ns (Edge 1: initializes all input D-FFs to A=0000, B=0001 -> Sum=0001, Cout=0)
*   2.5ns (Edge 2: latches A=1111, B=0001 -> Adder computes 1111+0001 = 10000: S=0000, Cout=1)
*   4.5ns (Edge 3: Output D-FFs capture the new Sum=0000 and Cout=1!)
Vclk clk gnd pulse 0 'SUPPLY' 0.5ns 50ps 50ps 1ns 2ns

* Input A_in is 0V at 0.5ns clock edge, rises to 1.8V at 1.5ns (before 2.5ns clock edge)
Va_in a_in gnd pulse 0 'SUPPLY' 1.5ns 50ps 50ps 4ns 8ns
Vb_in0 b_in0 gnd pulse 0 'SUPPLY' 0.1ns 50ps 50ps 6ns 8ns
Vb_in_zero b_zero gnd dc 0
Vcin_zero cin_zero gnd dc 0

* 8 Input D-Flip-Flops (4 for A, 4 for B) + 1 Input D-Flip-Flop for Cin = 9 Input D-FFs
Xdff_a0 a0_q a_in clk vdd_reg gnd dff_tspc
Xdff_a1 a1_q a_in clk vdd_reg gnd dff_tspc
Xdff_a2 a2_q a_in clk vdd_reg gnd dff_tspc
Xdff_a3 a3_q a_in clk vdd_reg gnd dff_tspc

Xdff_b0 b0_q b_in0 clk vdd_reg gnd dff_tspc
Xdff_b1 b1_q b_zero clk vdd_reg gnd dff_tspc
Xdff_b2 b2_q b_zero clk vdd_reg gnd dff_tspc
Xdff_b3 b3_q b_zero clk vdd_reg gnd dff_tspc

* 9th Input D-Flip-Flop for Cin (synchronizes Cin with A and B at posedge clk)
Xdff_cin c0_q cin_zero clk vdd_reg gnd dff_tspc

* 4-Bit CLA Core between Input and Output D-FFs (now driven by registered c0_q!)
Xcla_reg sr0 sr1 sr2 sr3 cr4 a0_q a1_q a2_q a3_q b0_q b1_q b2_q b3_q c0_q vdd_reg gnd cla_adder_4bit

* 5 Output D-Flip-Flops (4 for Sum, 1 for Cout) + 20L/10L Load Inverters
Xdff_s0 sum0_reg sr0 clk vdd_reg gnd dff_tspc
Xdff_s1 sum1_reg sr1 clk vdd_reg gnd dff_tspc
Xdff_s2 sum2_reg sr2 clk vdd_reg gnd dff_tspc
Xdff_s3 sum3_reg sr3 clk vdd_reg gnd dff_tspc
Xdff_cout cout_reg cr4 clk vdd_reg gnd dff_tspc

Xld_r0 sr0_l sum0_reg vdd_reg gnd inv wp={20*LAMBDA} wn={10*LAMBDA}
Xld_r1 sr1_l sum1_reg vdd_reg gnd inv wp={20*LAMBDA} wn={10*LAMBDA}
Xld_r2 sr2_l sum2_reg vdd_reg gnd inv wp={20*LAMBDA} wn={10*LAMBDA}
Xld_r3 sr3_l sum3_reg vdd_reg gnd inv wp={20*LAMBDA} wn={10*LAMBDA}
Xld_rc4 cr4_l cout_reg vdd_reg gnd inv wp={20*LAMBDA} wn={10*LAMBDA}

.tran 1ps 6ns

.control
set hcopypscolor = 1
set color0=white
set color1=black

run

* --- Q9 Measurements: Check both tpLH and tpHL across S0..S3 and C4 ---
meas tran tpHL_s0 TRIG v(c0) VAL=0.9 RISE=1 TARG v(s0) VAL=0.9 FALL=1
meas tran tpLH_s0 TRIG v(c0) VAL=0.9 FALL=1 TARG v(s0) VAL=0.9 RISE=1

meas tran tpHL_s1 TRIG v(c0) VAL=0.9 RISE=1 TARG v(s1) VAL=0.9 FALL=1
meas tran tpLH_s1 TRIG v(c0) VAL=0.9 FALL=1 TARG v(s1) VAL=0.9 RISE=1

meas tran tpHL_s2 TRIG v(c0) VAL=0.9 RISE=1 TARG v(s2) VAL=0.9 FALL=1
meas tran tpLH_s2 TRIG v(c0) VAL=0.9 FALL=1 TARG v(s2) VAL=0.9 RISE=1

meas tran tpHL_s3 TRIG v(c0) VAL=0.9 RISE=1 TARG v(s3) VAL=0.9 FALL=1
meas tran tpLH_s3 TRIG v(c0) VAL=0.9 FALL=1 TARG v(s3) VAL=0.9 RISE=1

meas tran tpLH_c4 TRIG v(c0) VAL=0.9 RISE=1 TARG v(c4) VAL=0.9 RISE=1
meas tran tpHL_c4 TRIG v(c0) VAL=0.9 FALL=1 TARG v(c4) VAL=0.9 FALL=1

* --- Q6 Measurement: Registered Adder Combinational Delay (at 2.5ns CLK edge) ---
* At 2.5ns, a0_q..a3_q rise 0->1 (RISE=1), causing cr4 to rise 0->1 and sr0 to fall 1->0
meas tran tpd_reg_c4 TRIG v(a0_q) VAL=0.9 RISE=1 TARG v(cr4) VAL=0.9 RISE=1
meas tran tpd_reg_s0 TRIG v(a0_q) VAL=0.9 RISE=1 TARG v(sr0) VAL=0.9 FALL=1

* --- Q11 Measurement: Average Dynamic Power & PDP of 4-bit CLA ---
meas tran i_avg AVG i(VDD) FROM=1ns TO=5ns
let P_avg = -1.8 * i_avg
let PDP = P_avg * tpLH_s1
print P_avg PDP

set curplottitle="Sagan Krishna Gupta(2025102102)-Part1-Q9-CriticalPath"
plot v(c0) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10
hardcopy q9_critpath.eps v(c0) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10

set curplottitle="Sagan Krishna Gupta(2025102102)-Part1-Q6-Registered-CLA"
plot v(clk) v(a0_q)+2 v(sr0)+4 v(cr4)+6 v(sum0_reg)+8 v(cout_reg)+10
hardcopy q6_registered_cla.eps v(clk) v(a0_q)+2 v(sr0)+4 v(cr4)+6 v(sum0_reg)+8 v(cout_reg)+10
.endc
.end