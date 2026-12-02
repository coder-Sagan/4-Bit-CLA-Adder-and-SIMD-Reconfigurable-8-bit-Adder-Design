* D-Flip-Flop Functionality and Clock-to-Q (t_pcq) Characterization
.include TSMC_180nm.txt
.include dff.sp

.param SUPPLY=1.8
.param LAMBDA=0.09u
.param width_P={20*LAMBDA}
.param width_N={10*LAMBDA}
.global gnd vdd

Vdd vdd gnd 'SUPPLY'

* Clock: 10ns period (100 MHz), rising edges at 5ns, 15ns, 25ns, 35ns
* Rise/Fall time = 50ps (realistic on-chip clock edge)
Vclk clk gnd pulse 0 'SUPPLY' 0ns 0.05ns 0.05ns 5ns 10ns

* Data D: Transitions at 2ns (0->1) and 12ns (1->0), well before 5ns and 15ns clock edges
Vd d gnd pulse 0 'SUPPLY' 2ns 0.05ns 0.05ns 10ns 20ns

* Instantiate TSPC D-Flip-Flop
Xdff q d clk vdd gnd tspc_dff

* Standard Load Inverter (Wp = 20*LAMBDA, Wn = 10*LAMBDA)
Mload_n q_load q gnd gnd CMOSN W={width_N} L={2*LAMBDA}
+ AS={5*width_N*LAMBDA} PS={10*LAMBDA+2*width_N} AD={5*width_N*LAMBDA} PD={10*LAMBDA+2*width_N}
Mload_p q_load q vdd vdd CMOSP W={width_P} L={2*LAMBDA}
+ AS={5*width_P*LAMBDA} PS={10*LAMBDA+2*width_P} AD={5*width_P*LAMBDA} PD={10*LAMBDA+2*width_P}

.tran 1p 30n

* Measure Nominal Clock-to-Q Delays (at 5ns and 15ns rising clock edges)
.measure tran tpcq_LH
+ TRIG v(clk) VAL='SUPPLY/2' RISE=1
+ TARG v(q)   VAL='SUPPLY/2' RISE=1

.measure tran tpcq_HL
+ TRIG v(clk) VAL='SUPPLY/2' RISE=2
+ TARG v(q)   VAL='SUPPLY/2' FALL=1

.measure tran tpcq_max param='max(tpcq_LH, tpcq_HL)'

.control
run
set curplottitle="YourName-RollNo-Q4-DFF-Functionality-tpcq"
set color0=white
set color1=black
set hcopypscolor=1
plot v(clk) v(d)+2 v(q)+4
hardcopy dff_functionality_tpcq.eps v(clk) v(d)+2 v(q)+4
.endc
.end
