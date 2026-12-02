* D-Flip-Flop Hold Time Characterization (D: 0 -> 1 after rising CLK at 5ns)
.include TSMC_180nm.txt
.include gates.sp
.include dff.sp

.param SUPPLY = 1.8
.param th_test = -28p

.param td_start = {5n + th_test}
.param td_end   = {5n + th_test + 30p}

.global gnd vdd
Vdd vdd gnd 'SUPPLY'

* First rising edge at 1ns initializes Q=0; second rising edge at 5ns tests Hold!
Vclk clk gnd pulse 0 'SUPPLY' 1n 30p 30p 2n 4n
Vd d gnd PWL(0n 0 {td_start} 0 {td_end} {SUPPLY})
*Vd d gnd PWL(0n {SUPPLY} {td_start} {SUPPLY} {td_end} 0)

Xdff q d clk vdd gnd tspc_dff
Xload q_ld q vdd gnd inv_cell WI={10*LAMBDA}

.tran 1p 7.5n

.measure tran q_at_7ns FIND v(q) AT=7n
.measure tran q_peak   MAX  v(q) FROM=5n TO=7n

.control
run
set color0=white
set color1=black
set hcopypscolor=1
set curplottitle="Sagan Krishna Gupta-2025102102-Q4-DFF-hold"
plot v(clk) v(d)+2 v(q)+4
.endc
.end
