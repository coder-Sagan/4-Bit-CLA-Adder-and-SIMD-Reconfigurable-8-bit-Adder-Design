* Post-Layout 4-Bit CLA Adder Worst-Case Propagation Delay (t_pd,max) (Question 9)
.include TSMC_180nm.txt
.include cla_4bit.spice

.param SUPPLY=1.8
.global gnd vdd

Vdd vdd gnd 'SUPPLY'

* Static Inputs: A = 1111 (all VDD), B = 0000 (all GND)
Va0 a0 gnd 'SUPPLY'
Va1 a1 gnd 'SUPPLY'
Va2 a2 gnd 'SUPPLY'
Va3 a3 gnd 'SUPPLY'

Vb0 b0 gnd 0
Vb1 b1 gnd 0
Vb2 b2 gnd 0
Vb3 b3 gnd 0

* Dynamic Input C0: Toggles 0 -> 1 at 5ns, and 1 -> 0 at 15ns
Vc0 c0 gnd pulse 0 'SUPPLY' 5ns 0.05ns 0.05ns 10ns 20ns

* Subcircuit for Required Load Inverter (Wp = 20L, Wn = 10L; scaled by .option scale=90n)
.subckt load_inv out in vdd gnd
    M1 out in gnd gnd CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
    M2 out in vdd vdd CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
.ends load_inv

* Attach 20L/10L Load Inverters to S0..S3 and C4
Xload_s0 s0_bar s0 vdd gnd load_inv
Xload_s1 s1_bar s1 vdd gnd load_inv
Xload_s2 s2_bar s2 vdd gnd load_inv
Xload_s3 s3_bar s3 vdd gnd load_inv
Xload_c4 c4_bar c4 vdd gnd load_inv

.tran 1p 25n

* 1. Measure Delays When C0 Rises 0 -> 1 at 5ns (S0..S3 Fall 1->0, C4 Rises 0->1)
.measure tran tpHL_s0 TRIG v(c0) VAL='SUPPLY/2' RISE=1 TARG v(s0) VAL='SUPPLY/2' FALL=1
.measure tran tpHL_s1 TRIG v(c0) VAL='SUPPLY/2' RISE=1 TARG v(s1) VAL='SUPPLY/2' FALL=1
.measure tran tpHL_s2 TRIG v(c0) VAL='SUPPLY/2' RISE=1 TARG v(s2) VAL='SUPPLY/2' FALL=1
.measure tran tpHL_s3 TRIG v(c0) VAL='SUPPLY/2' RISE=1 TARG v(s3) VAL='SUPPLY/2' FALL=1
.measure tran tpLH_c4 TRIG v(c0) VAL='SUPPLY/2' RISE=1 TARG v(c4) VAL='SUPPLY/2' RISE=1

* 2. Measure Delays When C0 Falls 1 -> 0 at 15ns (S0..S3 Rise 0->1, C4 Falls 1->0)
.measure tran tpLH_s0 TRIG v(c0) VAL='SUPPLY/2' FALL=1 TARG v(s0) VAL='SUPPLY/2' RISE=1
.measure tran tpLH_s1 TRIG v(c0) VAL='SUPPLY/2' FALL=1 TARG v(s1) VAL='SUPPLY/2' RISE=1
.measure tran tpLH_s2 TRIG v(c0) VAL='SUPPLY/2' FALL=1 TARG v(s2) VAL='SUPPLY/2' RISE=1
.measure tran tpLH_s3 TRIG v(c0) VAL='SUPPLY/2' FALL=1 TARG v(s3) VAL='SUPPLY/2' RISE=1
.measure tran tpHL_c4 TRIG v(c0) VAL='SUPPLY/2' FALL=1 TARG v(c4) VAL='SUPPLY/2' FALL=1

* 3. Automatically Compute Worst-Case Critical Path Delay (t_pd,max)
.measure tran max_rise_c0 param='max(max(tpHL_s0,tpHL_s1), max(tpHL_s2, max(tpHL_s3,tpLH_c4)))'
.measure tran max_fall_c0 param='max(max(tpLH_s0,tpLH_s1), max(tpLH_s2, max(tpLH_s3,tpHL_c4)))'
.measure tran tpd_max     param='max(max_rise_c0, max_fall_c0)'

.control
run
set curplottitle="Sagan Krishna Gupta-2025102102-PostLayout-Q9-CLA-Critical-Path-Delay"
set color0=white
set color1=black
set hcopypscolor=1
plot v(c0) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10
hardcopy cla_critical_path_postlayout.eps v(c0) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10
.endc
.end
