*======================================================================
* VLSI Design Project Library: Leaf Cells & 4-Bit Kogge-Stone CLA
* Author: Sagan Krishna Gupta (2025102102)
*======================================================================

* 1. Static CMOS Inverter (Default = Unit 8L/4L; parameterizable for 12L/6L and 20L/10L)
.subckt inv out in vdd gnd wp={8*LAMBDA} wn={4*LAMBDA}
M1 out in gnd gnd CMOSN W={wn} L={2*LAMBDA}
+ AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
M2 out in vdd vdd CMOSP W={wp} L={2*LAMBDA}
+ AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
.ends inv

* 2. 2-Input AND Gate (NAND2 + INV) -> Used for G_i and Group Propagate P_x:y
.subckt and2 out a b vdd gnd wp={8*LAMBDA} wn={8*LAMBDA}
Mn1 nand_out a n_mid gnd CMOSN W={wn} L={2*LAMBDA}
+ AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mn2 n_mid b gnd gnd CMOSN W={wn} L={2*LAMBDA}
+ AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mp1 nand_out a vdd vdd CMOSP W={wp} L={2*LAMBDA}
+ AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mp2 nand_out b vdd vdd CMOSP W={wp} L={2*LAMBDA}
+ AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Xinv out nand_out vdd gnd inv wp={8*LAMBDA} wn={4*LAMBDA}
.ends and2

* 3. Buffered Transmission-Gate XOR -> Used for P_i = A_i xor B_i and Sum S_i = P_i xor C_i
.subckt xor_buf out a b vdd gnd
Xinv_a a_bar a vdd gnd inv wp={8*LAMBDA} wn={4*LAMBDA}
Xinv_b b_bar b vdd gnd inv wp={8*LAMBDA} wn={4*LAMBDA}

* TG1 passes B when A=1; TG2 passes B_bar when A=0 -> forms XNOR at node xnor_n
Mtg1_n xnor_n a b gnd CMOSN W={4*LAMBDA} L={2*LAMBDA}
+ AS={5*4*LAMBDA*LAMBDA} PS={10*LAMBDA+2*4*LAMBDA} AD={5*4*LAMBDA*LAMBDA} PD={10*LAMBDA+2*4*LAMBDA}
Mtg1_p xnor_n a_bar b vdd CMOSP W={8*LAMBDA} L={2*LAMBDA}
+ AS={5*8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*8*LAMBDA} AD={5*8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*8*LAMBDA}

Mtg2_n xnor_n a_bar b_bar gnd CMOSN W={4*LAMBDA} L={2*LAMBDA}
+ AS={5*4*LAMBDA*LAMBDA} PS={10*LAMBDA+2*4*LAMBDA} AD={5*4*LAMBDA*LAMBDA} PD={10*LAMBDA+2*4*LAMBDA}
Mtg2_p xnor_n a b_bar vdd CMOSP W={8*LAMBDA} L={2*LAMBDA}
+ AS={5*8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*8*LAMBDA} AD={5*8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*8*LAMBDA}

* 1.5x Output Buffer Inverter (12L/6L) to drive 20L/10L load cleanly
Xinv_out out xnor_n vdd gnd inv wp={12*LAMBDA} wn={6*LAMBDA}
.ends xor_buf

* 4. AOI21 + Inverter Cell: Out = G + (P . Cin) -> Used for Group Generate G_x:y and Carries C_1..C_4
.subckt aoi21_carry out g p cin vdd gnd
Mp_p p1 p vdd vdd CMOSP W={16*LAMBDA} L={2*LAMBDA}
+ AS={5*16*LAMBDA*LAMBDA} PS={10*LAMBDA+2*16*LAMBDA} AD={5*16*LAMBDA*LAMBDA} PD={10*LAMBDA+2*16*LAMBDA}
Mp_c p1 cin vdd vdd CMOSP W={16*LAMBDA} L={2*LAMBDA}
+ AS={5*16*LAMBDA*LAMBDA} PS={10*LAMBDA+2*16*LAMBDA} AD={5*16*LAMBDA*LAMBDA} PD={10*LAMBDA+2*16*LAMBDA}
Mp_g aoi_out g p1 vdd CMOSP W={16*LAMBDA} L={2*LAMBDA}
+ AS={5*16*LAMBDA*LAMBDA} PS={10*LAMBDA+2*16*LAMBDA} AD={5*16*LAMBDA*LAMBDA} PD={10*LAMBDA+2*16*LAMBDA}

* Cin placed at top of NMOS stack (closest to aoi_out) for fastest critical path discharge
Mn_c aoi_out cin n1 gnd CMOSN W={8*LAMBDA} L={2*LAMBDA}
+ AS={5*8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*8*LAMBDA} AD={5*8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*8*LAMBDA}
Mn_p n1 p gnd gnd CMOSN W={8*LAMBDA} L={2*LAMBDA}
+ AS={5*8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*8*LAMBDA} AD={5*8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*8*LAMBDA}
Mn_g aoi_out g gnd gnd CMOSN W={4*LAMBDA} L={2*LAMBDA}
+ AS={5*4*LAMBDA*LAMBDA} PS={10*LAMBDA+2*4*LAMBDA} AD={5*4*LAMBDA*LAMBDA} PD={10*LAMBDA+2*4*LAMBDA}

Xinv_c out aoi_out vdd gnd inv wp={12*LAMBDA} wn={6*LAMBDA}
.ends aoi21_carry

* 5. 11-Transistor Positive-Edge TSPC D Flip-Flop
.subckt dff_tspc q d clk vdd gnd
* Stage 1: Master (Transparent when CLK=0: X = D_bar)
Mp1 p1 d vdd vdd CMOSP W={16*LAMBDA} L={2*LAMBDA}
+ AS={5*16*LAMBDA*LAMBDA} PS={10*LAMBDA+2*16*LAMBDA} AD={5*16*LAMBDA*LAMBDA} PD={10*LAMBDA+2*16*LAMBDA}
Mp2 x clk p1 vdd CMOSP W={16*LAMBDA} L={2*LAMBDA}
+ AS={5*16*LAMBDA*LAMBDA} PS={10*LAMBDA+2*16*LAMBDA} AD={5*16*LAMBDA*LAMBDA} PD={10*LAMBDA+2*16*LAMBDA}
Mn1 x d gnd gnd CMOSN W={4*LAMBDA} L={2*LAMBDA}
+ AS={5*4*LAMBDA*LAMBDA} PS={10*LAMBDA+2*4*LAMBDA} AD={5*4*LAMBDA*LAMBDA} PD={10*LAMBDA+2*4*LAMBDA}

* Stage 2: Precharge/Evaluate (Precharges Y=1 when CLK=0)
Mp3 y clk vdd vdd CMOSP W={8*LAMBDA} L={2*LAMBDA}
+ AS={5*8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*8*LAMBDA} AD={5*8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*8*LAMBDA}
Mn2 y x n2 gnd CMOSN W={8*LAMBDA} L={2*LAMBDA}
+ AS={5*8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*8*LAMBDA} AD={5*8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*8*LAMBDA}
Mn3 n2 clk gnd gnd CMOSN W={8*LAMBDA} L={2*LAMBDA}
+ AS={5*8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*8*LAMBDA} AD={5*8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*8*LAMBDA}

* Stage 3: Slave Latch (Captures on rising CLK edge)
Mp4 q_bar y vdd vdd CMOSP W={8*LAMBDA} L={2*LAMBDA}
+ AS={5*8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*8*LAMBDA} AD={5*8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*8*LAMBDA}
Mn4 q_bar clk n3 gnd CMOSN W={8*LAMBDA} L={2*LAMBDA}
+ AS={5*8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*8*LAMBDA} AD={5*8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*8*LAMBDA}
Mn5 n3 y gnd gnd CMOSN W={8*LAMBDA} L={2*LAMBDA}
+ AS={5*8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*8*LAMBDA} AD={5*8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*8*LAMBDA}

* Stage 4: Output Restoring Inverter (12L/6L)
Mp5 q q_bar vdd vdd CMOSP W={12*LAMBDA} L={2*LAMBDA}
+ AS={5*12*LAMBDA*LAMBDA} PS={10*LAMBDA+2*12*LAMBDA} AD={5*12*LAMBDA*LAMBDA} PD={10*LAMBDA+2*12*LAMBDA}
Mn6 q q_bar gnd gnd CMOSN W={6*LAMBDA} L={2*LAMBDA}
+ AS={5*6*LAMBDA*LAMBDA} PS={10*LAMBDA+2*6*LAMBDA} AD={5*6*LAMBDA*LAMBDA} PD={10*LAMBDA+2*6*LAMBDA}
.ends dff_tspc

* 6. Complete 4-Bit Kogge-Stone Carry Look-Ahead Adder (Combinational Core)
.subckt cla_adder_4bit s0 s1 s2 s3 c4 a0 a1 a2 a3 b0 b1 b2 b3 c0 vdd gnd
* --- Propagate & Generate (P/G) Block ---
Xxor_p0 p0 a0 b0 vdd gnd xor_buf
Xand_g0 g0 a0 b0 vdd gnd and2

Xxor_p1 p1 a1 b1 vdd gnd xor_buf
Xand_g1 g1 a1 b1 vdd gnd and2

Xxor_p2 p2 a2 b2 vdd gnd xor_buf
Xand_g2 g2 a2 b2 vdd gnd and2

Xxor_p3 p3 a3 b3 vdd gnd xor_buf
Xand_g3 g3 a3 b3 vdd gnd and2

* --- Carry Look-Ahead (CLA) Block: Prefix Level 1 ---
Xaoi_g10 g10 g1 p1 g0 vdd gnd aoi21_carry
Xand_p10 p10 p1 p0 vdd gnd and2

Xaoi_g32 g32 g3 p3 g2 vdd gnd aoi21_carry
Xand_p32 p32 p3 p2 vdd gnd and2

* --- Carry Look-Ahead (CLA) Block: Prefix Level 2 ---
Xaoi_g20 g20 g2 p2 g10 vdd gnd aoi21_carry
Xand_p20 p20 p2 p10 vdd gnd and2

Xaoi_g30 g30 g32 p32 g10 vdd gnd aoi21_carry
Xand_p30 p30 p32 p10 vdd gnd and2

* --- Carry Look-Ahead (CLA) Block: Parallel Carry Generation from C0 ---
Xcarry_c1 c1 g0  p0  c0 vdd gnd aoi21_carry
Xcarry_c2 c2 g10 p10 c0 vdd gnd aoi21_carry
Xcarry_c3 c3 g20 p20 c0 vdd gnd aoi21_carry
Xcarry_c4 c4 g30 p30 c0 vdd gnd aoi21_carry

* --- Sum Block (S_i = P_i xor C_i) ---
Xsum0 s0 p0 c0 vdd gnd xor_buf
Xsum1 s1 p1 c1 vdd gnd xor_buf
Xsum2 s2 p2 c2 vdd gnd xor_buf
Xsum3 s3 p3 c3 vdd gnd xor_buf
.ends cla_adder_4bit