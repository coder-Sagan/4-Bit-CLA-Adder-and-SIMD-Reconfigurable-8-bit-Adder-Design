* Post-Layout TSPC DFF Clock-to-Q (tcq) Characterization
.include TSMC_180nm.txt
.option scale=90n
.include tspc_dff_pex.sp

.param SUPPLY = 1.8
.global gnd vdd
Vdd vdd gnd 'SUPPLY'

* Rising CLK at 1ns (initializes Q=1), 5ns (measures tcq_hl), 9ns (measures tcq_lh)
Vclk clk gnd pulse 0 'SUPPLY' 1n 30p 30p 2n 4n

* D=1 at 1ns -> switches 1->0 at 4ns -> switches 0->1 at 8ns
Vd d gnd PWL(0n {SUPPLY}  4n {SUPPLY}  4.03n 0  8n 0  8.03n {SUPPLY})

Xdff q d clk vdd gnd tspc_dff
Xload q_ld q vdd gnd load_inv_scaled

.tran 1p 11n

.measure tran tcq_hl TRIG v(clk) VAL='SUPPLY/2' RISE=1 TD=4.5n TARG v(q) VAL='SUPPLY/2' FALL=1 TD=4.5n
.measure tran tcq_lh TRIG v(clk) VAL='SUPPLY/2' RISE=1 TD=8.5n TARG v(q) VAL='SUPPLY/2' RISE=1 TD=8.5n
.measure tran tcq_0  param='max(tcq_hl, tcq_lh)'
.measure tran tcq_5pct_limit param='1.05 * tcq_0'

.control
run
set color0=white
set color1=black
set hcopypscolor=1
set curplottitle="Sagan Krishna Gupta-2025102102-Q5-DFF-PostLayout-tcq"
plot v(clk) v(d)+2 v(q)+4
hardcopy dff_pex_tcq.eps v(clk) v(d)+2 v(q)+4
.endc
.end
