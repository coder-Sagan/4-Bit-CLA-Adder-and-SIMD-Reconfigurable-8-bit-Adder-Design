* VLSI Design Course Project - Part-I Q4: D-FF Setup, Hold, and Clk-to-Q Delay
* Author: Sagan Krishna Gupta (2025102102)

.include TSMC_180nm.txt
.param SUPPLY = 1.8
.param LAMBDA = 0.09u
.global gnd vdd

VDD vdd gnd 'SUPPLY'
.include part1_lib.sp

* Clock: Period = 2ns -> Rising edges at 0.5ns (latches D=0), 2.5ns (latches D=1), 4.5ns (latches D=0)
Vclk clk gnd pulse 0 'SUPPLY' 0.5ns 50ps 50ps 1ns 2ns

* Data D: 0V at 0.5ns edge -> Rises to 1.8V at 1.5ns -> Falls to 0V at 3.5ns
Vd d gnd pulse 0 'SUPPLY' 1.5ns 50ps 50ps 2ns 6ns

Xdff q d clk vdd gnd dff_tspc
Xload q_load q vdd gnd inv wp={20*LAMBDA} wn={10*LAMBDA}

.tran 0.5ps 6ns

.control
set hcopypscolor = 1
set color0=white
set color1=black

run

* 1. Clock-to-Q Delay (t_pcq):
* At 2.5ns (RISE=2 of clk), Q rises 0->1 (RISE=1 of q)
* At 4.5ns (RISE=3 of clk), Q falls 1->0 (FALL=2 of q, since FALL=1 was initial reset at 0.5ns)
meas tran tpcq_LH TRIG v(clk) VAL=0.9 RISE=2 TARG v(q) VAL=0.9 RISE=1
meas tran tpcq_HL TRIG v(clk) VAL=0.9 RISE=3 TARG v(q) VAL=0.9 FALL=2

* 2. Setup Time (Delay from D transition to Master Latch internal node X settling)
meas tran tsetup_rise TRIG v(d) VAL=0.9 RISE=1 TARG v(xdff.x) VAL=0.9 FALL=1
meas tran tsetup_fall TRIG v(d) VAL=0.9 FALL=1 TARG v(xdff.x) VAL=0.9 RISE=1

* 3. Hold Time (Time from rising CLK edge at 4.5ns until Stage 2 node Y discharges)
meas tran thold TRIG v(clk) VAL=0.9 RISE=3 TARG v(xdff.y) VAL=0.9 FALL=2

set curplottitle="Sagan Krishna Gupta(2025102102)-Part1-Q4-DFF-Timing"
plot v(clk) v(d)+2 v(xdff.x)+4 v(xdff.y)+6 v(q)+8
hardcopy q4_dff_timing.eps v(clk) v(d)+2 v(xdff.x)+4 v(xdff.y)+6 v(q)+8
.endc
.end