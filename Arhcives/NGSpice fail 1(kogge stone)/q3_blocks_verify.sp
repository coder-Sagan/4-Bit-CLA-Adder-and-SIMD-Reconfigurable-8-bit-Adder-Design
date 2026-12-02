* VLSI Design Course Project - Part-I Q3: Functional Verification of Each Block
* Author: Sagan Krishna Gupta (2025102102)

.include TSMC_180nm.txt
.param SUPPLY = 1.8
.param LAMBDA = 0.09u
.global gnd vdd

VDD vdd gnd 'SUPPLY'
.include part1_lib.sp

* Input test signals cycling through all binary combinations
Va a gnd pulse 0 'SUPPLY' 0ns 50ps 50ps 4ns 8ns
Vb b gnd pulse 0 'SUPPLY' 0ns 50ps 50ps 2ns 4ns
Vcin cin gnd pulse 0 'SUPPLY' 0ns 50ps 50ps 1ns 2ns
Vclk clk gnd pulse 0 'SUPPLY' 0.5ns 50ps 50ps 1ns 2ns

* Instantiate individual blocks
Xpg_xor p_out a b vdd gnd xor_buf
Xpg_and g_out a b vdd gnd and2
Xcla_cell c_out g_out p_out cin vdd gnd aoi21_carry
Xsum_cell s_out p_out cin vdd gnd xor_buf
Xdff_cell q_out a clk vdd gnd dff_tspc

.tran 1ps 8ns

.control
set hcopypscolor = 1
set color0=white
set color1=black

run

set curplottitle="Sagan Krishna Gupta(2025102102)-Part1-Q3-Blocks"
plot v(a) v(b)+2 v(cin)+4 v(p_out)+6 v(g_out)+8 v(c_out)+10 v(s_out)+12
hardcopy q3_combinational_blocks.eps v(a) v(b)+2 v(cin)+4 v(p_out)+6 v(g_out)+8 v(c_out)+10 v(s_out)+12

set curplottitle="Sagan Krishna Gupta(2025102102)-Part1-Q3-DFF"
plot v(clk) v(a)+2 v(q_out)+4
hardcopy q3_dff_block.eps v(clk) v(a)+2 v(q_out)+4
.endc
.end