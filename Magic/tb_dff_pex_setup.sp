* Post-Layout TSPC DFF Setup Time Characterization (5% tcq degradation criterion)
.include TSMC_180nm.txt
.option scale=90n
.include tspc_dff_pex.sp

.param SUPPLY = 1.8
* Sweep t_skew (e.g., 150p down to 70p) until tcq_hl or tcq_lh hits 1.05 * tcq_0
.param t_skew = 48p

.param td1_start = {5n - t_skew}
.param td1_end   = {5n - t_skew + 30p}
.param td2_start = {9n - t_skew}
.param td2_end   = {9n - t_skew + 30p}

.global gnd vdd
Vdd vdd gnd 'SUPPLY'

* 1ns edge latches D=1 to initialize Q=1; 5ns tests 1->0 setup; 9ns tests 0->1 setup
Vclk clk gnd pulse 0 'SUPPLY' 1n 30p 30p 2n 4n
Vd d gnd PWL(0n {SUPPLY}  {td1_start} {SUPPLY}  {td1_end} 0  {td2_start} 0  {td2_end} {SUPPLY})

Xdff q d clk vdd gnd tspc_dff
Xload q_ld q vdd gnd load_inv_scaled

.tran 1p 11n

.measure tran tcq_hl TRIG v(clk) VAL='SUPPLY/2' RISE=1 TD=4.5n TARG v(q) VAL='SUPPLY/2' FALL=1 TD=4.5n
.measure tran tcq_lh TRIG v(clk) VAL='SUPPLY/2' RISE=1 TD=8.5n TARG v(q) VAL='SUPPLY/2' RISE=1 TD=8.5n

.control
run
set color0=white
set color1=black
set hcopypscolor=1
set curplottitle="Sagan Krishna Gupta-2025102102-Q5-DFF-PostLayout-setup"
plot v(clk) v(d)+2 v(q)+4
hardcopy dff_pex_setup.eps v(clk) v(d)+2 v(q)+4
.endc
.end
