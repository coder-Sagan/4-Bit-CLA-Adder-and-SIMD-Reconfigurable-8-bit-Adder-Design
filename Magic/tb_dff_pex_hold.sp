* Post-Layout TSPC DFF Hold Time Characterization
.include TSMC_180nm.txt
.option scale=90n
.include tspc_dff_pex.sp

.param SUPPLY = 1.8
* Sweep th_test (e.g., -50p to +30p) for both active source lines below
.param th_test = -18p

.param td_start = {5n + th_test}
.param td_end   = {5n + th_test + 30p}

.global gnd vdd
Vdd vdd gnd 'SUPPLY'

* Rising CLK at 1ns initializes Q; rising CLK at 5ns tests Hold
Vclk clk gnd pulse 0 'SUPPLY' 1n 30p 30p 2n 4n

* CASE A (Active): D switches 0 -> 1 around 5ns (tests hold when Q=0)
*Vd d gnd PWL(0n 0 {td_start} 0 {td_end} {SUPPLY})

* CASE B (Uncomment to test D: 1 -> 0 around 5ns when Q=1; comment out Case A above)
Vd d gnd PWL(0n {SUPPLY} {td_start} {SUPPLY} {td_end} 0)

Xdff q d clk vdd gnd tspc_dff
Xload q_ld q vdd gnd load_inv_scaled

.tran 1p 7.5n

.measure tran q_settled FIND v(q) AT=7.4n
.measure tran q_max     MAX  v(q) FROM=5n TO=7.4n
.measure tran q_min     MIN  v(q) FROM=5n TO=7.4n

.control
run
set color0=white
set color1=black
set hcopypscolor=1
set curplottitle="Sagan Krishna Gupta-2025102102-Q5-DFF-PostLayout-hold"
plot v(clk) v(d)+2 v(q)+4
hardcopy dff_pex_hold.eps v(clk) v(d)+2 v(q)+4
.endc
.end
