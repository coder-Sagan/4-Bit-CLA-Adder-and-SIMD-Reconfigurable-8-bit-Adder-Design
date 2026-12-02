* Post-Layout Custom Critical Path Characterization — Vector 2 (Part-I Q9)
* G-Tree 7-Stage Critical Path: A = 1011, B = 0100 <-> 0101 (B0 toggles), C0 = 0
* Path: B0 -> NAND2(g0_b) -> INV_2X(g0) -> AOI21(g01_b) -> INV_2X(g01) -> carry_gate(c) -> inv_skew(c3) -> XOR2(s3)
.include TSMC_180nm.txt
.include cla_4bit.spice

.param SUPPLY=1.8
.global gnd vdd
Vdd vdd gnd 'SUPPLY'

* Static Inputs for Vector 2: A = 1011, B[3:1] = 010, C0 = 0
Va3 a3 gnd 'SUPPLY'
Va2 a2 gnd 0
Va1 a1 gnd 'SUPPLY'
Va0 a0 gnd 'SUPPLY'

Vb3 b3 gnd 0
Vb2 b2 gnd 'SUPPLY'
Vb1 b1 gnd 0
Vc0 c0 gnd 0

* Dynamic Input B0: Toggles 0 -> 1 at 5ns, and 1 -> 0 at 15ns
Vb0 b0 gnd pulse 0 'SUPPLY' 5ns 0.05ns 0.05ns 10ns 20ns

* Required 20L/10L Load Inverters (scaled by .option scale=90n from cla_4bit.spice)
.subckt load_inv out in vdd gnd
    M1 out in gnd gnd CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
    M2 out in vdd vdd CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
.ends load_inv

Xload_s0 s0_bar s0 vdd gnd load_inv
Xload_s1 s1_bar s1 vdd gnd load_inv
Xload_s2 s2_bar s2 vdd gnd load_inv
Xload_s3 s3_bar s3 vdd gnd load_inv
Xload_c4 c4_bar c4 vdd gnd load_inv

.tran 1p 25n

* 1. B0 rises 0 -> 1 at 5ns: S0..S3 fall 1 -> 0, C4 rises 0 -> 1
.measure tran tpHL_s0 TRIG v(b0) VAL='SUPPLY/2' RISE=1 TARG v(s0) VAL='SUPPLY/2' FALL=1
.measure tran tpHL_s1 TRIG v(b0) VAL='SUPPLY/2' RISE=1 TARG v(s1) VAL='SUPPLY/2' FALL=1
.measure tran tpHL_s2 TRIG v(b0) VAL='SUPPLY/2' RISE=1 TARG v(s2) VAL='SUPPLY/2' FALL=1
.measure tran tpHL_s3 TRIG v(b0) VAL='SUPPLY/2' RISE=1 TARG v(s3) VAL='SUPPLY/2' FALL=1
.measure tran tpLH_c4 TRIG v(b0) VAL='SUPPLY/2' RISE=1 TARG v(c4) VAL='SUPPLY/2' RISE=1

* 2. B0 falls 1 -> 0 at 15ns: S0..S3 rise 0 -> 1, C4 falls 1 -> 0
.measure tran tpLH_s0 TRIG v(b0) VAL='SUPPLY/2' FALL=1 TARG v(s0) VAL='SUPPLY/2' RISE=1
.measure tran tpLH_s1 TRIG v(b0) VAL='SUPPLY/2' FALL=1 TARG v(s1) VAL='SUPPLY/2' RISE=1
.measure tran tpLH_s2 TRIG v(b0) VAL='SUPPLY/2' FALL=1 TARG v(s2) VAL='SUPPLY/2' RISE=1
.measure tran tpLH_s3 TRIG v(b0) VAL='SUPPLY/2' FALL=1 TARG v(s3) VAL='SUPPLY/2' RISE=1
.measure tran tpHL_c4 TRIG v(b0) VAL='SUPPLY/2' FALL=1 TARG v(c4) VAL='SUPPLY/2' FALL=1

* 3. Worst-Case Critical Path Delay (t_pd,max)
.measure tran max_rise_b0 param='max(max(tpHL_s0,tpHL_s1), max(tpHL_s2, max(tpHL_s3,tpLH_c4)))'
.measure tran max_fall_b0 param='max(max(tpLH_s0,tpLH_s1), max(tpLH_s2, max(tpLH_s3,tpHL_c4)))'
.measure tran tpd_max     param='max(max_rise_b0, max_fall_b0)'

.control
run
set curplottitle="Sagan Krishna Gupta-2025102102-Part1-Q9-CLA-Critical-Path-Vec2"
set color0=white
set color1=black
set hcopypscolor=1
plot v(b0) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10
hardcopy cla_q9_vec2_postlayout.eps v(b0) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10
.endc
.end
