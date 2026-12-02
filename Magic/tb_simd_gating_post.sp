* Post-Layout Verification of Carry-Gating Cell (simd_gating_cell.spice)
.include TSMC_180nm.txt
.include simd_gating_cell.spice

.param SUPPLY=1.8
.global gnd vdd
Vdd vdd gnd 'SUPPLY'

* 0-2ns: simd_mode=0, cout0 pulses 0->1->0 (cin1 must follow cout0)
* 2-4ns: simd_mode=1, cout0 pulses 0->1->0 (cin1 must remain clamped at 0V)
Vmode simd_mode gnd pulse 0 'SUPPLY' 2.0n 30p 30p 2.0n 4.5n
Vcout cout0     gnd pulse 0 'SUPPLY' 0.5n 30p 30p 0.8n 2.0n

* Instantiate extracted post-layout subcircuit (check pin order against .subckt line if needed)
Xgate simd_mode cout0 cin1 vdd gnd simd_gating_cell

.subckt load_inv out in vdd gnd
    M1 out in gnd gnd CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
    M2 out in vdd vdd CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
.ends load_inv
Xload cin1_bar cin1 vdd gnd load_inv

.tran 1p 4.2n
.measure tran tpd_gate_lh TRIG v(cout0) VAL='SUPPLY/2' RISE=1 TARG v(cin1) VAL='SUPPLY/2' RISE=1
.measure tran tpd_gate_hl TRIG v(cout0) VAL='SUPPLY/2' FALL=1 TARG v(cin1) VAL='SUPPLY/2' FALL=1
.measure tran v_blocked   MAX  v(cin1) FROM=2.1n TO=4.0n

.control
run
plot v(simd_mode) v(cout0)+2 v(cin1)+4
.endc
.end
