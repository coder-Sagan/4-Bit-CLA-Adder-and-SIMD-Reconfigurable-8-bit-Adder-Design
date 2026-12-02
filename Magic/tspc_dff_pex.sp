* Post-Layout Extracted 11T TSPC DFF + 20L/10L Load Inverter
* Requires .option scale=90n in top-level testbench

.subckt tspc_dff q d clk vdd gnd
M1000 a_52_12# clk a_43_12# Gnd CMOSN w=10 l=2
+  ad=90p pd=38u as=39p ps=19u
M1001 a_17_12# d gnd Gnd CMOSN w=6 l=2
+  ad=36p pd=24u as=30p ps=22u
M1002 a_52_12# clk vdd vdd CMOSP w=6 l=2
+  ad=30p pd=22u as=30p ps=22u
M1003 a_17_61# d vdd vdd CMOSP w=20 l=2
+  ad=60p pd=26u as=100p ps=50u
M1004 a_74_12# a_52_12# gnd Gnd CMOSN w=8 l=2
+  ad=24p pd=14u as=40p ps=26u
M1005 a_74_61# a_52_12# vdd vdd CMOSP w=16 l=2
+  ad=80p pd=42u as=80p ps=42u
M1006 q a_74_61# gnd Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=50p ps=30u
M1007 a_17_12# clk a_17_61# vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=60p ps=26u
M1008 a_74_61# clk a_74_12# Gnd CMOSN w=8 l=2
+  ad=40p pd=26u as=24p ps=14u
M1009 q a_74_61# vdd vdd CMOSP w=20 l=2
+  ad=0.16n pd=56u as=100p ps=50u
M1010 a_43_12# a_17_12# gnd Gnd CMOSN w=12 l=2
+  ad=39p pd=19u as=60p ps=34u
C0 vdd q 0.02441f
C1 q a_74_61# 0.03125f
C2 a_52_12# vdd 0.0591f
C3 a_52_12# a_74_61# 0.00339f
C4 vdd clk 0.57056f
C5 a_74_61# clk 0.01947f
C6 a_74_61# a_74_12# 0
C7 vdd a_74_61# 0.06074f
C8 a_17_12# clk 0.05762f
C9 gnd q 0.01215f
C10 a_17_12# vdd 0.01985f
C11 d clk 0.01133f
C12 gnd a_43_12# 0
C13 a_52_12# gnd 0.00927f
C14 gnd clk 0.00193f
C15 gnd a_74_12# 0
C16 d vdd 0.02336f
C17 vdd a_17_61# 0
C18 gnd a_74_61# 0.03134f
C19 d a_17_12# 0.03701f
C20 a_17_12# gnd 0.03268f
C21 a_17_12# a_17_61# 0
C22 d gnd 0.0021f
C23 a_52_12# a_43_12# 0
C24 a_52_12# clk 0.09782f
C25 q 0 0.17168f
C26 gnd 0 0.54653f
C27 a_74_61# 0 0.48068f
C28 a_52_12# 0 0.39095f
C29 a_17_12# 0 0.37777f
C30 d 0 0.3421f
C31 clk 0 1.81724f
C32 vdd 0 10.0313f
.ends tspc_dff

* Required 20L/10L Load Inverter (scaled by .option scale=90n)
.subckt load_inv_scaled out in vdd gnd
M1 out in gnd gnd CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M2 out in vdd vdd CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
.ends load_inv_scaled
