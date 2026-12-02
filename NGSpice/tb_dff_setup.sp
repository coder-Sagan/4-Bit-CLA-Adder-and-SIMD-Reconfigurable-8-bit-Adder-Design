* D-Flip-Flop Setup Time Characterization
.include TSMC_180nm.txt
.include gates.sp
.include dff.sp

.param SUPPLY = 1.8
.param t_skew = 74p
*74
.param td1_start = {5n - t_skew}
.param td1_end   = {5n - t_skew + 30p}
.param td2_start = {10n - t_skew}
.param td2_end   = {10n - t_skew + 30p}

.global gnd vdd
Vdd vdd gnd 'SUPPLY'

Vclk clk gnd pulse 0 'SUPPLY' 5n 30p 30p 2.5n 5n
Vd d gnd PWL(0n {SUPPLY}  {td1_start} {SUPPLY}  {td1_end} 0  {td2_start} 0  {td2_end} {SUPPLY})

Xdff q d clk vdd gnd tspc_dff
Xload q_ld q vdd gnd inv_cell WI={10*LAMBDA}

.tran 1p 12n

.measure tran tcq_hl TRIG v(clk) VAL='SUPPLY/2' RISE=1 TARG v(q) VAL='SUPPLY/2' FALL=1
.measure tran tcq_lh TRIG v(clk) VAL='SUPPLY/2' RISE=2 TARG v(q) VAL='SUPPLY/2' RISE=1

.control
run
set color0=white
set color1=black
set hcopypscolor=1
set curplottitle="Sagan Krishna Gupta-2025102102-Part1-Q4-DFF-setup"
plot v(clk) v(d)+2 v(q)+4
.endc
.end
