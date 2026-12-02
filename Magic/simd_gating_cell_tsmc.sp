* SPICE3 file created from simd_gating_cell.ext - technology: scmos

.option scale=90n

M1000 vdd cout0 a_23_60# vdd CMOSP w=20 l=2
+  ad=0.19n pd=54u as=60p ps=26u
M1001 vdd simd_mode a_8_12# vdd CMOSP w=20 l=2
+  ad=60p pd=26u as=100p ps=50u
M1002 a_23_60# cout0 a_23_12# Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=60p ps=26u
M1003 gnd simd_mode a_8_12# Gnd CMOSN w=10 l=2
+  ad=50p pd=26u as=50p ps=30u
M1004 a_23_60# a_8_12# vdd vdd CMOSP w=20 l=2
+  ad=60p pd=26u as=60p ps=26u
M1005 cin1 a_23_60# vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.19n ps=54u
M1006 a_23_12# a_8_12# gnd Gnd CMOSN w=20 l=2
+  ad=60p pd=26u as=50p ps=26u
M1007 cin1 a_23_60# gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=100p ps=50u
C0 gnd simd_mode 0.00226f
C1 cin1 a_23_60# 0.03751f
C2 gnd cin1 0
C3 gnd a_23_60# 0.00278f
C4 a_8_12# vdd 0.04989f
C5 vdd simd_mode 0.13505f
C6 a_8_12# cout0 0.06604f
C7 cin1 vdd 0.03038f
C8 vdd a_23_60# 0.05954f
C9 cout0 simd_mode 0.03248f
C10 cout0 a_23_60# 0.01536f
C11 gnd cout0 0
C12 a_8_12# simd_mode 0.08261f
C13 cout0 vdd 0.17212f
C14 a_8_12# a_23_60# 0.00234f
C15 gnd a_8_12# 0.02335f
C16 a_23_12# a_23_60# 0
C17 gnd a_23_12# 0
C18 gnd 0 0.28841f 
C19 cin1 0 0.16933f 
C20 a_23_60# 0 0.40285f 
C21 a_8_12# 0 0.27841f 
C22 cout0 0 0.63625f 
C23 simd_mode 0 0.33719f 
C24 vdd 0 5.02404f 
