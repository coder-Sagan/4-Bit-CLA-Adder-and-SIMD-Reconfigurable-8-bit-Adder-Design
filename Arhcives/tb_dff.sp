* Standalone 11T TSPC D-Flip-Flop Characterization (Part-I Q3 & Q4)
.include TSMC_180nm.txt
.include gates.sp
.include dff.sp

.param SUPPLY = 1.8
* Adjust t_skew to sweep setup (positive before 5ns) and hold (positive after 5ns)
.param td_fall = 4.0ns
.param td_rise = 9.0ns

.global gnd vdd
Vdd vdd gnd 'SUPPLY'

* Clock: Rising edges at 5ns and 10ns (sharp 30ps edges for TSPC)
Vclk clk gnd pulse 0 'SUPPLY' 5ns 30ps 30ps 2.5ns 5ns

* Data: Starts at 1, falls 1->0 before 5ns edge, rises 0->1 before 10ns edge
Vd d gnd PWL(0ns 'SUPPLY'  'td_fall' 'SUPPLY'  'td_fall+30ps' 0  'td_rise' 0  'td_rise+30ps' 'SUPPLY')

* Instantiate 1X TSPC D-Flip-Flop + Standard 20L/10L Load Inverter
Xdff q d clk vdd gnd tspc_dff
Xload q_ld q vdd gnd inv_cell WI={10*LAMBDA}

* Measure Clk-to-Q Propagation Delays at 50% VDD (0.9V)
.measure tran tcq_hl TRIG v(clk) VAL='SUPPLY/2' RISE=1 TARG v(q) VAL='SUPPLY/2' FALL=1
.measure tran tcq_lh TRIG v(clk) VAL='SUPPLY/2' RISE=2 TARG v(q) VAL='SUPPLY/2' RISE=1
.measure tran tcq_max param='max(tcq_hl, tcq_lh)'

.tran 1p 13n

.control
  run
  set color0=white
  set color1=black
  set hcopypscolor=1
  set curplottitle="YourName-RollNo-Part1-Q4-TSPC-DFF"
  plot v(clk) v(d)+2 v(q)+4
  hardcopy dff_char.eps v(clk) v(d)+2 v(q)+4
.endc
.end
