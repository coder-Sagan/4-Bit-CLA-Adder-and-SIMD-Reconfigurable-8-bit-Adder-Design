* D-Flip-Flop Clock-to-Q (tcq) Characterization
.include TSMC_180nm.txt
.include gates.sp
.include dff.sp

.param SUPPLY = 1.8
.global gnd vdd

Vdd vdd gnd 'SUPPLY'

* Rising clock edges at 5ns and 10ns
Vclk clk gnd pulse 0 'SUPPLY' 5n 30p 30p 2.5n 5n

* D switches 1ns before each rising clock edge (ample setup margin)
Vd d gnd PWL(0n {SUPPLY}  4n {SUPPLY}  4.03n 0  9n 0  9.03n {SUPPLY})

* Instantiate 1X DFF + Required 20L/10L Load Inverter
Xdff q d clk vdd gnd tspc_dff
Xload q_ld q vdd gnd inv_cell WI={10*LAMBDA}

.tran 1p 12n

.measure tran tcq_hl TRIG v(clk) VAL='SUPPLY/2' RISE=1 TD=4.5n TARG v(q) VAL='SUPPLY/2' FALL=1 TD=4.5n
.measure tran tcq_lh TRIG v(clk) VAL='SUPPLY/2' RISE=1 TD=9.5n TARG v(q) VAL='SUPPLY/2' RISE=1 TD=9.5n
.measure tran tcq_max param='max(tcq_hl, tcq_lh)'

.control
run
set color0=white
set color1=black
set hcopypscolor=1
set curplottitle="Sagan Krishna Gupta-2025102102-Part1-Q4-DFF-tcq"
plot v(clk) v(d)+2 v(q)+4
hardcopy dff_tcq.eps v(clk) v(d)+2 v(q)+4
.endc
.end
