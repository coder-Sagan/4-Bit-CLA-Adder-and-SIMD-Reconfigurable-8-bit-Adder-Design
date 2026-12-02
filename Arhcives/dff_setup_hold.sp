* Automated Setup Time (t_setup) and Hold Time (t_hold) Characterization
.include TSMC_180nm.txt
.include dff.sp

.param SUPPLY=1.8
.param LAMBDA=0.09u
.param width_P={20*LAMBDA}
.param width_N={10*LAMBDA}
.param t_skew=100p
.global gnd vdd

Vdd vdd gnd 'SUPPLY'

* Clock: Rising edge 1 at 5.025ns (50% VDD), Rising edge 2 at 15.025ns (50% VDD)
Vclk clk gnd pulse 0 'SUPPLY' 5ns 0.05ns 0.05ns 5ns 10ns

* 1. Setup 0->1 Input: D rises at (5ns - t_skew)
Vd_su1 d_su1 gnd pulse 0 'SUPPLY' {5n - t_skew} 0.05ns 0.05ns 15ns 30ns

* 2. Setup 1->0 Input: D=1 at 5ns (loads Q=1), then D falls at (15ns - t_skew)
Vd_su0 d_su0 gnd pulse 'SUPPLY' 0 {15n - t_skew} 0.05ns 0.05ns 15ns 30ns

* 3. Hold 1 Input: D=1 initially, then falls 1->0 at (5ns + t_skew)
Vd_hd1 d_hd1 gnd pulse 'SUPPLY' 0 {5n + t_skew} 0.05ns 0.05ns 15ns 30ns

* 4. Hold 0 Input: D=1 at 5ns (loads Q=1), falls to 0 at 10ns, then rises 0->1 at (15ns + t_skew)
Vd_hd0 d_hd0 gnd pwl(0 1.8 10n 1.8 10.05n 0 {15n + t_skew} 0 {15.05n + t_skew} 1.8 25n 1.8)

* 4 DFF Instances Under Test + 20L/10L Load Inverters
Xsu1 q_su1 d_su1 clk vdd gnd tspc_dff
Msu1n ql1 q_su1 gnd gnd CMOSN W={width_N} L={2*LAMBDA}
Msu1p ql1 q_su1 vdd vdd CMOSP W={width_P} L={2*LAMBDA}

Xsu0 q_su0 d_su0 clk vdd gnd tspc_dff
Msu0n ql0 q_su0 gnd gnd CMOSN W={width_N} L={2*LAMBDA}
Msu0p ql0 q_su0 vdd vdd CMOSP W={width_P} L={2*LAMBDA}

Xhd1 q_hd1 d_hd1 clk vdd gnd tspc_dff
Mhd1n ql2 q_hd1 gnd gnd CMOSN W={width_N} L={2*LAMBDA}
Mhd1p ql2 q_hd1 vdd vdd CMOSP W={width_P} L={2*LAMBDA}

Xhd0 q_hd0 d_hd0 clk vdd gnd tspc_dff
Mhd0n ql3 q_hd0 gnd gnd CMOSN W={width_N} L={2*LAMBDA}
Mhd0p ql3 q_hd0 vdd vdd CMOSP W={width_P} L={2*LAMBDA}

.tran 1p 20n

* Setup Time Measurements (at current t_skew)
.measure tran tsetup_LH TRIG v(d_su1) VAL='SUPPLY/2' RISE=1 TARG v(clk) VAL='SUPPLY/2' RISE=1
.measure tran tpcq_suLH TRIG v(clk)   VAL='SUPPLY/2' RISE=1 TARG v(q_su1) VAL='SUPPLY/2' RISE=1

.measure tran tsetup_HL TRIG v(d_su0) VAL='SUPPLY/2' FALL=1 TARG v(clk) VAL='SUPPLY/2' RISE=2
.measure tran tpcq_suHL TRIG v(clk)   VAL='SUPPLY/2' RISE=2 TARG v(q_su0) VAL='SUPPLY/2' FALL=1

* Hold Time Measurements (at current t_skew)
.measure tran thold_1   TRIG v(clk) VAL='SUPPLY/2' RISE=1 TARG v(d_hd1) VAL='SUPPLY/2' FALL=1
.measure tran tpcq_hd1  TRIG v(clk) VAL='SUPPLY/2' RISE=1 TARG v(q_hd1) VAL='SUPPLY/2' RISE=1

.measure tran thold_0   TRIG v(clk) VAL='SUPPLY/2' RISE=2 TARG v(d_hd0) VAL='SUPPLY/2' RISE=1
.measure tran tpcq_hd0  TRIG v(clk) VAL='SUPPLY/2' RISE=2 TARG v(q_hd0) VAL='SUPPLY/2' FALL=1

.control
set color0=white
set color1=black
set hcopypscolor=1

echo "=========================================================="
echo "  SWEEPING t_skew FOR SETUP AND HOLD CHARACTERIZATION"
echo "=========================================================="
foreach skew_val 200p 100p 60p 40p 30p 25p 20p 15p 10p 5p 0p -5p -10p -15p -20p -25p -30p
    echo ">>> Running for t_skew = $skew_val"
    alterparam t_skew = $skew_val
    reset
    run
end
.endc
.end
