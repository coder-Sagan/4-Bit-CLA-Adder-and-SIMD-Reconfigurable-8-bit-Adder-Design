* SPICE3 file created from cla_8bit_simd.ext - technology: scmos

.option scale=90n
.subckt cla_8bit_simd s0 s1 s2 s3 s4 s5 s6 s7 c8 c4_low a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode vdd gnd

M1000 Xld_s0/out s0 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=100p ps=50u
M1001 Xld_s0/out s0 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=50p ps=30u
M1002 Xld_s1/out s1 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=17.44n ps=7.61m
M1003 Xld_s1/out s1 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=8.43n ps=4.364m
M1004 Xld_s2/out s2 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1005 Xld_s2/out s2 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1006 Xld_s3/out s3 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1007 Xld_s3/out s3 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1008 Xld_s5/out s5 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1009 Xld_s5/out s5 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1010 Xld_s4/out s4 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1011 Xld_s4/out s4 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1012 Xld_s6/out s6 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1013 Xld_s6/out s6 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1014 Xld_s7/out s7 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1015 Xld_s7/out s7 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1016 vdd c4_low Xgating/a_23_60# vdd CMOSP w=20 l=2
+  ad=0.19n pd=54u as=60p ps=26u
M1017 vdd simd_mode Xgating/a_8_12# vdd CMOSP w=20 l=2
+  ad=60p pd=26u as=100p ps=50u
M1018 Xgating/a_23_60# c4_low Xgating/a_23_12# Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=60p ps=26u
M1019 gnd simd_mode Xgating/a_8_12# Gnd CMOSN w=10 l=2
+  ad=50p pd=26u as=50p ps=30u
M1020 Xgating/a_23_60# Xgating/a_8_12# vdd vdd CMOSP w=20 l=2
+  ad=60p pd=26u as=60p ps=26u
M1021 Xcla1/c0 Xgating/a_23_60# vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.19n ps=54u
M1022 Xgating/a_23_12# Xgating/a_8_12# gnd Gnd CMOSN w=20 l=2
+  ad=60p pd=26u as=50p ps=26u
M1023 Xcla1/c0 Xgating/a_23_60# gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=100p ps=50u
M1024 Xcla0/Xc1/in Xcla0/Xg0/out Xcla0/Xc1_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.12n ps=46u
M1025 vdd cin0 Xcla0/Xc1_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.12n pd=46u as=0.2n ps=90u
M1026 Xcla0/Xc1/in Xcla0/Xg0/out gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=55p ps=26u
M1027 Xcla0/Xc1_b/a_15_12# cin0 Xcla0/Xc1/in Gnd CMOSN w=20 l=2
+  ad=60p pd=26u as=100p ps=50u
M1028 Xcla0/Xc1_b/a_8_60# Xcla0/Xc1_b/b vdd vdd CMOSP w=40 l=2
+  ad=0.12n pd=46u as=0.12n ps=46u
M1029 gnd Xcla0/Xc1_b/b Xcla0/Xc1_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=55p pd=26u as=60p ps=26u
M1030 Xcla0/Xp01/in Xcla0/Xp01_b/a vdd vdd CMOSP w=20 l=2
+  ad=60p pd=26u as=100p ps=50u
M1031 Xcla0/Xp01_b/a_15_12# Xcla0/Xp01_b/a Xcla0/Xp01/in Gnd CMOSN w=20 l=2
+  ad=60p pd=26u as=100p ps=50u
M1032 vdd Xcla0/Xc1_b/b Xcla0/Xp01/in vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=60p ps=26u
M1033 gnd Xcla0/Xc1_b/b Xcla0/Xp01_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=60p ps=26u
M1034 Xcla0/Xs0/a cin0 s0 vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0.12n ps=38u
M1035 Xcla0/Xs0/a_14_12# Xcla0/Xs0/a gnd Gnd CMOSN w=20 l=2
+  ad=0.14n pd=54u as=100p ps=50u
M1036 Xcla0/Xs0/a_14_12# Xcla0/Xs0/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0.2n ps=90u
M1037 s0 Xcla0/Xs0/a_14_12# cin0 Gnd CMOSN w=10 l=2
+  ad=40p pd=18u as=60p ps=32u
M1038 s0 Xcla0/Xs0/a cin0 vdd CMOSP w=30 l=2
+  ad=0.12n pd=38u as=0.18n ps=72u
M1039 Xcla0/Xs0/a_14_12# cin0 s0 Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=40p ps=18u
M1040 Xcla0/Xg3/in a3 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1041 Xcla0/Xg3_b/a_15_12# a3 Xcla0/Xg3/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1042 vdd b3 Xcla0/Xg3/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1043 gnd b3 Xcla0/Xg3_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1044 Xcla0/Xpor3_b/a_15_60# a3 vdd vdd CMOSP w=40 l=2
+  ad=0.12n pd=46u as=0.2n ps=90u
M1045 Xcla0/Xpor3/in a3 gnd Gnd CMOSN w=10 l=2
+  ad=30p pd=16u as=50p ps=30u
M1046 Xcla0/Xpor3/in b3 Xcla0/Xpor3_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.12n ps=46u
M1047 gnd b3 Xcla0/Xpor3/in Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=30p ps=16u
M1048 Xcla0/Xs1/a Xcla0/Xs1/b s1 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1049 Xcla0/Xs1/a_14_12# Xcla0/Xs1/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1050 Xcla0/Xs1/a_14_12# Xcla0/Xs1/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1051 s1 Xcla0/Xs1/a_14_12# Xcla0/Xs1/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.11n ps=62u
M1052 s1 Xcla0/Xs1/a Xcla0/Xs1/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.28n ps=0.122m
M1053 Xcla0/Xs1/a_14_12# Xcla0/Xs1/b s1 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1054 Xcla0/Xs3/a Xcla0/Xs3/b s3 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1055 Xcla0/Xs3/a_14_12# Xcla0/Xs3/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1056 Xcla0/Xs3/a_14_12# Xcla0/Xs3/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1057 s3 Xcla0/Xs3/a_14_12# Xcla0/Xs3/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.18n ps=90u
M1058 s3 Xcla0/Xs3/a Xcla0/Xs3/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.33n ps=0.142m
M1059 Xcla0/Xs3/a_14_12# Xcla0/Xs3/b s3 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1060 Xcla0/Xs2/a Xcla0/Xs2/b s2 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1061 Xcla0/Xs2/a_14_12# Xcla0/Xs2/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1062 Xcla0/Xs2/a_14_12# Xcla0/Xs2/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1063 s2 Xcla0/Xs2/a_14_12# Xcla0/Xs2/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.16n ps=82u
M1064 s2 Xcla0/Xs2/a Xcla0/Xs2/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.38n ps=0.162m
M1065 Xcla0/Xs2/a_14_12# Xcla0/Xs2/b s2 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1066 a0 b0 Xcla0/Xs0/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0.42n ps=0.148m
M1067 Xcla0/Xp0/a_14_12# a0 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1068 Xcla0/Xp0/a_14_12# a0 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1069 Xcla0/Xs0/a Xcla0/Xp0/a_14_12# b0 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1070 Xcla0/Xs0/a a0 b0 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1071 Xcla0/Xp0/a_14_12# b0 Xcla0/Xs0/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1072 a1 b1 Xcla0/Xs1/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1073 Xcla0/Xp1/a_14_12# a1 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1074 Xcla0/Xp1/a_14_12# a1 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1075 Xcla0/Xs1/a Xcla0/Xp1/a_14_12# b1 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1076 Xcla0/Xs1/a a1 b1 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1077 Xcla0/Xp1/a_14_12# b1 Xcla0/Xs1/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1078 vdd cin0 Xcla0/Xc4_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0.24n pd=68u as=0.3n ps=0.13m
M1079 Xcla0/Xc4_b/a_8_60# Xcla0/Xc4_b/e vdd vdd CMOSP w=60 l=2
+  ad=0.24n pd=68u as=0.24n ps=68u
M1080 Xcla0/Xc4_b/a_15_12# cin0 Xcla0/Xc4_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0.12n pd=38u as=0.15n ps=70u
M1081 Xcla0/Xc4_b/a_35_60# Xcla0/Xc4_b/c Xcla0/Xc4_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0.18n pd=68u as=0.24n ps=68u
M1082 gnd Xcla0/Xc4_b/e Xcla0/Xc4_b/a_15_12# Gnd CMOSN w=30 l=2
+  ad=90p pd=38u as=0.12n ps=38u
M1083 Xcla0/Xc4/in Xcla0/Xc4_b/a Xcla0/Xc4_b/a_35_60# vdd CMOSP w=60 l=2
+  ad=0.3n pd=0.13m as=0.3n ps=0.13m
M1084 vdd Xcla0/Xc4_b/b Xcla0/Xc4_b/a_35_60# vdd CMOSP w=30 l=2
+  ad=0.15n pd=70u as=0.18n ps=68u
M1085 Xcla0/Xc4_b/a_8_12# Xcla0/Xc4_b/c gnd Gnd CMOSN w=15 l=2
+  ad=90p pd=38u as=90p ps=38u
M1086 gnd Xcla0/Xc4_b/a Xcla0/Xc4/in Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0.11n ps=44u
M1087 Xcla0/Xc4/in Xcla0/Xc4_b/b Xcla0/Xc4_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0.11n pd=44u as=90p ps=38u
M1088 a2 b2 Xcla0/Xs2/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1089 Xcla0/Xp2/a_14_12# a2 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1090 Xcla0/Xp2/a_14_12# a2 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1091 Xcla0/Xs2/a Xcla0/Xp2/a_14_12# b2 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1092 Xcla0/Xs2/a a2 b2 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1093 Xcla0/Xp2/a_14_12# b2 Xcla0/Xs2/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1094 Xcla0/Xg1/in a1 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1095 Xcla0/Xg1_b/a_15_12# a1 Xcla0/Xg1/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1096 vdd b1 Xcla0/Xg1/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1097 gnd b1 Xcla0/Xg1_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1098 Xcla0/Xpor1_b/a_15_60# a1 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1099 Xcla0/Xpor1/in a1 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1100 Xcla0/Xpor1/in b1 Xcla0/Xpor1_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1101 gnd b1 Xcla0/Xpor1/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1102 a3 b3 Xcla0/Xs3/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1103 Xcla0/Xp3/a_14_12# a3 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1104 Xcla0/Xp3/a_14_12# a3 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1105 Xcla0/Xs3/a Xcla0/Xp3/a_14_12# b3 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1106 Xcla0/Xs3/a a3 b3 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1107 Xcla0/Xp3/a_14_12# b3 Xcla0/Xs3/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1108 Xcla0/Xc2/in Xcla0/Xc4_b/c Xcla0/Xc2_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1109 vdd cin0 Xcla0/Xc2_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1110 Xcla0/Xc2/in Xcla0/Xc4_b/c gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1111 Xcla0/Xc2_b/a_15_12# cin0 Xcla0/Xc2/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1112 Xcla0/Xc2_b/a_8_60# Xcla0/Xc4_b/e vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1113 gnd Xcla0/Xc4_b/e Xcla0/Xc2_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1114 Xcla0/Xg23/in Xcla0/Xg3/out Xcla0/Xg23_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1115 vdd Xcla0/Xp23_b/a Xcla0/Xg23_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1116 Xcla0/Xg23/in Xcla0/Xg3/out gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1117 Xcla0/Xg23_b/a_15_12# Xcla0/Xp23_b/a Xcla0/Xg23/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1118 Xcla0/Xg23_b/a_8_60# Xcla0/Xg2/out vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1119 gnd Xcla0/Xg2/out Xcla0/Xg23_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1120 Xcla0/Xg0/out Xcla0/Xg0/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.2n ps=90u
M1121 Xcla0/Xg0/out Xcla0/Xg0/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=100p ps=50u
M1122 Xcla0/Xg1/out Xcla0/Xg1/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1123 Xcla0/Xg1/out Xcla0/Xg1/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1124 Xcla0/Xg2/out Xcla0/Xg2/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1125 Xcla0/Xg2/out Xcla0/Xg2/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1126 Xcla0/Xg3/out Xcla0/Xg3/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1127 Xcla0/Xg3/out Xcla0/Xg3/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1128 Xcla0/Xs1/b Xcla0/Xc1/in vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1129 Xcla0/Xs1/b Xcla0/Xc1/in gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1130 Xcla0/Xs2/b Xcla0/Xc2/in vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1131 Xcla0/Xs2/b Xcla0/Xc2/in gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1132 c4_low Xcla0/Xc4/in vdd vdd CMOSP w=30 l=2
+  ad=0.15n pd=70u as=0.15n ps=70u
M1133 c4_low Xcla0/Xc4/in gnd Gnd CMOSN w=24 l=2
+  ad=0.12n pd=58u as=0.12n ps=58u
M1134 Xcla0/Xs3/b Xcla0/Xc3/in vdd vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1135 Xcla0/Xs3/b Xcla0/Xc3/in gnd Gnd CMOSN w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1136 Xcla0/Xp23/in Xcla0/Xp23_b/a vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1137 Xcla0/Xp23_b/a_15_12# Xcla0/Xp23_b/a Xcla0/Xp23/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1138 vdd Xcla0/Xc3_b/b Xcla0/Xp23/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1139 gnd Xcla0/Xc3_b/b Xcla0/Xp23_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1140 Xcla0/Xc1_b/b Xcla0/Xpor0/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1141 Xcla0/Xc1_b/b Xcla0/Xpor0/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1142 Xcla0/Xpor2_b/a_15_60# a2 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1143 Xcla0/Xpor2/in a2 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1144 Xcla0/Xpor2/in b2 Xcla0/Xpor2_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1145 gnd b2 Xcla0/Xpor2/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1146 Xcla0/Xp01_b/a Xcla0/Xpor1/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1147 Xcla0/Xp01_b/a Xcla0/Xpor1/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1148 Xcla0/Xc4_b/a Xcla0/Xg23/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1149 Xcla0/Xc4_b/a Xcla0/Xg23/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1150 Xcla0/Xg2/in a2 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1151 Xcla0/Xg2_b/a_15_12# a2 Xcla0/Xg2/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1152 vdd b2 Xcla0/Xg2/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1153 gnd b2 Xcla0/Xg2_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1154 Xcla0/Xc3_b/b Xcla0/Xpor2/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1155 Xcla0/Xc3_b/b Xcla0/Xpor2/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1156 Xcla0/Xc4_b/c Xcla0/Xg01/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1157 Xcla0/Xc4_b/c Xcla0/Xg01/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1158 Xcla0/Xp23_b/a Xcla0/Xpor3/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1159 Xcla0/Xp23_b/a Xcla0/Xpor3/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1160 Xcla0/Xg0/in a0 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1161 Xcla0/Xg0_b/a_15_12# a0 Xcla0/Xg0/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1162 vdd b0 Xcla0/Xg0/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1163 gnd b0 Xcla0/Xg0_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1164 Xcla0/Xpor0_b/a_15_60# a0 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1165 Xcla0/Xpor0/in a0 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1166 Xcla0/Xpor0/in b0 Xcla0/Xpor0_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1167 gnd b0 Xcla0/Xpor0/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1168 vdd cin0 Xcla0/Xc3_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0.78n ps=0.266m
M1169 Xcla0/Xc3_b/a_8_60# Xcla0/Xc4_b/e vdd vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0 ps=0
M1170 Xcla0/Xc3_b/a_15_12# cin0 Xcla0/Xc3_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0.24n pd=76u as=0.33n ps=0.146m
M1171 Xcla0/Xc3_b/a_35_60# Xcla0/Xc4_b/c Xcla0/Xc3_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0.66n pd=0.266m as=0 ps=0
M1172 gnd Xcla0/Xc4_b/e Xcla0/Xc3_b/a_15_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1173 Xcla0/Xc3/in Xcla0/Xg2/out Xcla0/Xc3_b/a_35_60# vdd CMOSP w=60 l=2
+  ad=0.3n pd=0.13m as=0 ps=0
M1174 vdd Xcla0/Xc3_b/b Xcla0/Xc3_b/a_35_60# vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1175 Xcla0/Xc3_b/a_8_12# Xcla0/Xc4_b/c gnd Gnd CMOSN w=15 l=2
+  ad=0 pd=0 as=0 ps=0
M1176 gnd Xcla0/Xg2/out Xcla0/Xc3/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0.22n ps=88u
M1177 Xcla0/Xc3/in Xcla0/Xc3_b/b Xcla0/Xc3_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1178 Xcla0/Xc4_b/b Xcla0/Xp23/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1179 Xcla0/Xc4_b/b Xcla0/Xp23/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1180 Xcla0/Xg01/in Xcla0/Xg1/out Xcla0/Xg01_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1181 vdd Xcla0/Xp01_b/a Xcla0/Xg01_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1182 Xcla0/Xg01/in Xcla0/Xg1/out gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1183 Xcla0/Xg01_b/a_15_12# Xcla0/Xp01_b/a Xcla0/Xg01/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1184 Xcla0/Xg01_b/a_8_60# Xcla0/Xg0/out vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1185 gnd Xcla0/Xg0/out Xcla0/Xg01_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1186 Xcla0/Xc4_b/e Xcla0/Xp01/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1187 Xcla0/Xc4_b/e Xcla0/Xp01/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1188 Xcla1/Xc1/in Xcla1/Xg0/out Xcla1/Xc1_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1189 vdd Xcla1/c0 Xcla1/Xc1_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1190 Xcla1/Xc1/in Xcla1/Xg0/out gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1191 Xcla1/Xc1_b/a_15_12# Xcla1/c0 Xcla1/Xc1/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1192 Xcla1/Xc1_b/a_8_60# Xcla1/Xc1_b/b vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1193 gnd Xcla1/Xc1_b/b Xcla1/Xc1_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1194 Xcla1/Xp01/in Xcla1/Xp01_b/a vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1195 Xcla1/Xp01_b/a_15_12# Xcla1/Xp01_b/a Xcla1/Xp01/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1196 vdd Xcla1/Xc1_b/b Xcla1/Xp01/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1197 gnd Xcla1/Xc1_b/b Xcla1/Xp01_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1198 Xcla1/Xs0/a Xcla1/c0 s4 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1199 Xcla1/Xs0/a_14_12# Xcla1/Xs0/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1200 Xcla1/Xs0/a_14_12# Xcla1/Xs0/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1201 s4 Xcla1/Xs0/a_14_12# Xcla1/c0 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.16n ps=82u
M1202 s4 Xcla1/Xs0/a Xcla1/c0 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.38n ps=0.162m
M1203 Xcla1/Xs0/a_14_12# Xcla1/c0 s4 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1204 Xcla1/Xg3/in a7 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1205 Xcla1/Xg3_b/a_15_12# a7 Xcla1/Xg3/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1206 vdd b7 Xcla1/Xg3/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1207 gnd b7 Xcla1/Xg3_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1208 Xcla1/Xpor3_b/a_15_60# a7 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1209 Xcla1/Xpor3/in a7 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1210 Xcla1/Xpor3/in b7 Xcla1/Xpor3_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1211 gnd b7 Xcla1/Xpor3/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1212 Xcla1/Xs1/a Xcla1/Xs1/b s5 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1213 Xcla1/Xs1/a_14_12# Xcla1/Xs1/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1214 Xcla1/Xs1/a_14_12# Xcla1/Xs1/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1215 s5 Xcla1/Xs1/a_14_12# Xcla1/Xs1/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.11n ps=62u
M1216 s5 Xcla1/Xs1/a Xcla1/Xs1/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.28n ps=0.122m
M1217 Xcla1/Xs1/a_14_12# Xcla1/Xs1/b s5 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1218 Xcla1/Xs3/a Xcla1/Xs3/b s7 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1219 Xcla1/Xs3/a_14_12# Xcla1/Xs3/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1220 Xcla1/Xs3/a_14_12# Xcla1/Xs3/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1221 s7 Xcla1/Xs3/a_14_12# Xcla1/Xs3/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.18n ps=90u
M1222 s7 Xcla1/Xs3/a Xcla1/Xs3/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.33n ps=0.142m
M1223 Xcla1/Xs3/a_14_12# Xcla1/Xs3/b s7 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1224 Xcla1/Xs2/a Xcla1/Xs2/b s6 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1225 Xcla1/Xs2/a_14_12# Xcla1/Xs2/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1226 Xcla1/Xs2/a_14_12# Xcla1/Xs2/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1227 s6 Xcla1/Xs2/a_14_12# Xcla1/Xs2/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.16n ps=82u
M1228 s6 Xcla1/Xs2/a Xcla1/Xs2/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.38n ps=0.162m
M1229 Xcla1/Xs2/a_14_12# Xcla1/Xs2/b s6 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1230 a4 b4 Xcla1/Xs0/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1231 Xcla1/Xp0/a_14_12# a4 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1232 Xcla1/Xp0/a_14_12# a4 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1233 Xcla1/Xs0/a Xcla1/Xp0/a_14_12# b4 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1234 Xcla1/Xs0/a a4 b4 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1235 Xcla1/Xp0/a_14_12# b4 Xcla1/Xs0/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1236 a5 b5 Xcla1/Xs1/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1237 Xcla1/Xp1/a_14_12# a5 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1238 Xcla1/Xp1/a_14_12# a5 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1239 Xcla1/Xs1/a Xcla1/Xp1/a_14_12# b5 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1240 Xcla1/Xs1/a a5 b5 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1241 Xcla1/Xp1/a_14_12# b5 Xcla1/Xs1/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1242 vdd Xcla1/c0 Xcla1/Xc4_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0.78n ps=0.266m
M1243 Xcla1/Xc4_b/a_8_60# Xcla1/Xc4_b/e vdd vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0 ps=0
M1244 Xcla1/Xc4_b/a_15_12# Xcla1/c0 Xcla1/Xc4_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0.24n pd=76u as=0.33n ps=0.146m
M1245 Xcla1/Xc4_b/a_35_60# Xcla1/Xc4_b/c Xcla1/Xc4_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0.66n pd=0.266m as=0 ps=0
M1246 gnd Xcla1/Xc4_b/e Xcla1/Xc4_b/a_15_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1247 Xcla1/Xc4/in Xcla1/Xc4_b/a Xcla1/Xc4_b/a_35_60# vdd CMOSP w=60 l=2
+  ad=0.3n pd=0.13m as=0 ps=0
M1248 vdd Xcla1/Xc4_b/b Xcla1/Xc4_b/a_35_60# vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1249 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4_b/c gnd Gnd CMOSN w=15 l=2
+  ad=0 pd=0 as=0 ps=0
M1250 gnd Xcla1/Xc4_b/a Xcla1/Xc4/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0.22n ps=88u
M1251 Xcla1/Xc4/in Xcla1/Xc4_b/b Xcla1/Xc4_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1252 a6 b6 Xcla1/Xs2/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1253 Xcla1/Xp2/a_14_12# a6 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1254 Xcla1/Xp2/a_14_12# a6 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1255 Xcla1/Xs2/a Xcla1/Xp2/a_14_12# b6 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1256 Xcla1/Xs2/a a6 b6 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1257 Xcla1/Xp2/a_14_12# b6 Xcla1/Xs2/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1258 Xcla1/Xg1/in a5 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1259 Xcla1/Xg1_b/a_15_12# a5 Xcla1/Xg1/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1260 vdd b5 Xcla1/Xg1/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1261 gnd b5 Xcla1/Xg1_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1262 Xcla1/Xpor1_b/a_15_60# a5 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1263 Xcla1/Xpor1/in a5 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1264 Xcla1/Xpor1/in b5 Xcla1/Xpor1_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1265 gnd b5 Xcla1/Xpor1/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1266 a7 b7 Xcla1/Xs3/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1267 Xcla1/Xp3/a_14_12# a7 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1268 Xcla1/Xp3/a_14_12# a7 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1269 Xcla1/Xs3/a Xcla1/Xp3/a_14_12# b7 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1270 Xcla1/Xs3/a a7 b7 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1271 Xcla1/Xp3/a_14_12# b7 Xcla1/Xs3/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1272 Xcla1/Xc2/in Xcla1/Xc4_b/c Xcla1/Xc2_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1273 vdd Xcla1/c0 Xcla1/Xc2_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1274 Xcla1/Xc2/in Xcla1/Xc4_b/c gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1275 Xcla1/Xc2_b/a_15_12# Xcla1/c0 Xcla1/Xc2/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1276 Xcla1/Xc2_b/a_8_60# Xcla1/Xc4_b/e vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1277 gnd Xcla1/Xc4_b/e Xcla1/Xc2_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1278 Xcla1/Xg23/in Xcla1/Xg3/out Xcla1/Xg23_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1279 vdd Xcla1/Xp23_b/a Xcla1/Xg23_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1280 Xcla1/Xg23/in Xcla1/Xg3/out gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1281 Xcla1/Xg23_b/a_15_12# Xcla1/Xp23_b/a Xcla1/Xg23/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1282 Xcla1/Xg23_b/a_8_60# Xcla1/Xg2/out vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1283 gnd Xcla1/Xg2/out Xcla1/Xg23_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1284 Xcla1/Xg0/out Xcla1/Xg0/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1285 Xcla1/Xg0/out Xcla1/Xg0/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1286 Xcla1/Xg1/out Xcla1/Xg1/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1287 Xcla1/Xg1/out Xcla1/Xg1/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1288 Xcla1/Xg2/out Xcla1/Xg2/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1289 Xcla1/Xg2/out Xcla1/Xg2/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1290 Xcla1/Xg3/out Xcla1/Xg3/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1291 Xcla1/Xg3/out Xcla1/Xg3/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1292 Xcla1/Xs1/b Xcla1/Xc1/in vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1293 Xcla1/Xs1/b Xcla1/Xc1/in gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1294 Xcla1/Xs2/b Xcla1/Xc2/in vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1295 Xcla1/Xs2/b Xcla1/Xc2/in gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1296 c8 Xcla1/Xc4/in vdd vdd CMOSP w=30 l=2
+  ad=0.15n pd=70u as=0 ps=0
M1297 c8 Xcla1/Xc4/in gnd Gnd CMOSN w=24 l=2
+  ad=0.12n pd=58u as=0 ps=0
M1298 Xcla1/Xs3/b Xcla1/Xc3/in vdd vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1299 Xcla1/Xs3/b Xcla1/Xc3/in gnd Gnd CMOSN w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1300 Xcla1/Xp23/in Xcla1/Xp23_b/a vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1301 Xcla1/Xp23_b/a_15_12# Xcla1/Xp23_b/a Xcla1/Xp23/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1302 vdd Xcla1/Xc3_b/b Xcla1/Xp23/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1303 gnd Xcla1/Xc3_b/b Xcla1/Xp23_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1304 Xcla1/Xc1_b/b Xcla1/Xpor0/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1305 Xcla1/Xc1_b/b Xcla1/Xpor0/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1306 Xcla1/Xpor2_b/a_15_60# a6 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1307 Xcla1/Xpor2/in a6 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1308 Xcla1/Xpor2/in b6 Xcla1/Xpor2_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1309 gnd b6 Xcla1/Xpor2/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1310 Xcla1/Xp01_b/a Xcla1/Xpor1/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1311 Xcla1/Xp01_b/a Xcla1/Xpor1/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1312 Xcla1/Xc4_b/a Xcla1/Xg23/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1313 Xcla1/Xc4_b/a Xcla1/Xg23/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1314 Xcla1/Xg2/in a6 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1315 Xcla1/Xg2_b/a_15_12# a6 Xcla1/Xg2/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1316 vdd b6 Xcla1/Xg2/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1317 gnd b6 Xcla1/Xg2_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1318 Xcla1/Xc3_b/b Xcla1/Xpor2/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1319 Xcla1/Xc3_b/b Xcla1/Xpor2/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1320 Xcla1/Xc4_b/c Xcla1/Xg01/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1321 Xcla1/Xc4_b/c Xcla1/Xg01/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1322 Xcla1/Xp23_b/a Xcla1/Xpor3/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1323 Xcla1/Xp23_b/a Xcla1/Xpor3/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1324 Xcla1/Xg0/in a4 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1325 Xcla1/Xg0_b/a_15_12# a4 Xcla1/Xg0/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1326 vdd b4 Xcla1/Xg0/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1327 gnd b4 Xcla1/Xg0_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1328 Xcla1/Xpor0_b/a_15_60# a4 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1329 Xcla1/Xpor0/in a4 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1330 Xcla1/Xpor0/in b4 Xcla1/Xpor0_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1331 gnd b4 Xcla1/Xpor0/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1332 vdd Xcla1/c0 Xcla1/Xc3_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0.78n ps=0.266m
M1333 Xcla1/Xc3_b/a_8_60# Xcla1/Xc4_b/e vdd vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0 ps=0
M1334 Xcla1/Xc3_b/a_15_12# Xcla1/c0 Xcla1/Xc3_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0.24n pd=76u as=0.33n ps=0.146m
M1335 Xcla1/Xc3_b/a_35_60# Xcla1/Xc4_b/c Xcla1/Xc3_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0.66n pd=0.266m as=0 ps=0
M1336 gnd Xcla1/Xc4_b/e Xcla1/Xc3_b/a_15_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1337 Xcla1/Xc3/in Xcla1/Xg2/out Xcla1/Xc3_b/a_35_60# vdd CMOSP w=60 l=2
+  ad=0.3n pd=0.13m as=0 ps=0
M1338 vdd Xcla1/Xc3_b/b Xcla1/Xc3_b/a_35_60# vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1339 Xcla1/Xc3_b/a_8_12# Xcla1/Xc4_b/c gnd Gnd CMOSN w=15 l=2
+  ad=0 pd=0 as=0 ps=0
M1340 gnd Xcla1/Xg2/out Xcla1/Xc3/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0.22n ps=88u
M1341 Xcla1/Xc3/in Xcla1/Xc3_b/b Xcla1/Xc3_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1342 Xcla1/Xc4_b/b Xcla1/Xp23/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1343 Xcla1/Xc4_b/b Xcla1/Xp23/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1344 Xcla1/Xg01/in Xcla1/Xg1/out Xcla1/Xg01_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1345 vdd Xcla1/Xp01_b/a Xcla1/Xg01_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1346 Xcla1/Xg01/in Xcla1/Xg1/out gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1347 Xcla1/Xg01_b/a_15_12# Xcla1/Xp01_b/a Xcla1/Xg01/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1348 Xcla1/Xg01_b/a_8_60# Xcla1/Xg0/out vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1349 gnd Xcla1/Xg0/out Xcla1/Xg01_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1350 Xcla1/Xc4_b/e Xcla1/Xp01/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1351 Xcla1/Xc4_b/e Xcla1/Xp01/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1352 Xld_c8/out c8 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1353 Xld_c8/out c8 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
C0 Xcla0/Xp01_b/a cin0 0
C1 Xcla0/Xg3/out gnd 0.23612f
C2 Xcla0/Xp2/a_14_12# a2 0.03774f
C3 Xcla1/Xg0/in vdd 0.07209f
C4 Xcla1/Xc1_b/a_8_60# Xcla1/Xg0/out 0.00613f
C5 a3 Xcla0/Xp23_b/a 0.05201f
C6 Xcla0/Xc4_b/e Xcla0/Xc1_b/b 0.00824f
C7 Xcla1/c0 Xcla1/Xc4_b/b 0.01086f
C8 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4_b/c 0.0082f
C9 Xcla1/Xp01_b/a b5 0.52914f
C10 Xcla1/Xp1/a_14_12# gnd 0.01816f
C11 Xcla1/c0 Xcla1/Xs0/a_14_12# 0.17765f
C12 Xcla0/Xpor1/in Xcla0/Xp01_b/a 0.03872f
C13 Xcla0/Xg2/out Xcla0/Xp23_b/a 0.07268f
C14 Xcla1/Xp23_b/a_15_12# gnd 0
C15 Xcla1/Xg01_b/a_8_60# vdd 0.01319f
C16 Xcla0/Xg2/out Xcla0/Xc4_b/c 0.19204f
C17 Xcla0/Xs1/b a0 0.00876f
C18 s3 c4_low 0.00637f
C19 Xcla0/Xc1_b/b cin0 0.07753f
C20 Xcla1/Xc4_b/a_8_60# vdd 0.01627f
C21 gnd Xcla0/Xc4_b/a_8_12# 0.0355f
C22 s7 c8 0.00637f
C23 Xcla0/Xs2/a_14_12# Xcla0/Xs2/a 0.03774f
C24 Xcla1/c0 Xcla1/Xg0/in 0.00466f
C25 Xcla0/Xc1/in Xcla0/Xc1_b/b 0.00744f
C26 Xcla0/Xg23/in Xcla0/Xc4_b/a 0.03872f
C27 Xcla0/Xg0/out Xcla0/Xg01_b/a_8_60# 0.0055f
C28 gnd s5 0.0232f
C29 Xcla1/Xp23_b/a vdd 0.10128f
C30 Xcla0/Xpor2/in gnd 0.05599f
C31 Xcla0/Xc4_b/e Xcla0/Xc3_b/a_8_12# 0.0055f
C32 Xcla0/Xg2/out Xcla0/Xg23_b/a_8_60# 0.0055f
C33 Xcla0/Xg23/in Xcla0/Xp23_b/a 0.03056f
C34 Xcla0/Xg0/out vdd 0.52411f
C35 Xcla1/Xs3/a gnd 0.0028f
C36 Xcla1/Xp1/a_14_12# Xcla1/Xs2/b 0.01042f
C37 Xcla1/Xc3_b/a_8_12# Xcla1/c0 0.00564f
C38 Xcla0/Xc3_b/a_8_12# cin0 0.00564f
C39 vdd s1 0.06784f
C40 Xcla1/c0 Xcla1/Xc4_b/a_8_60# 0.0055f
C41 b3 c4_low 0.01684f
C42 s4 gnd 0.03794f
C43 b3 Xcla0/Xg3/out 0.01666f
C44 vdd Xcla0/Xc4/in 0.03492f
C45 s7 Xcla1/Xs3/b 0.1364f
C46 Xcla0/Xg23/in Xcla0/Xg23_b/a_8_60# 0.02117f
C47 b2 gnd 0.02979f
C48 Xcla0/Xp0/a_14_12# b0 0.17765f
C49 c4_low Xcla0/Xs3/b 0.00678f
C50 c4_low Xcla0/Xp23_b/a 0.01053f
C51 b1 gnd 0.05215f
C52 Xcla1/Xpor1/in vdd 0.0296f
C53 vdd Xcla1/Xg0/out 0.52411f
C54 Xcla0/Xg3/out Xcla0/Xp23_b/a 0.11682f
C55 a7 Xcla1/Xg3/out 0.01618f
C56 Xcla1/Xg1/in gnd 0.00243f
C57 gnd b0 0.02979f
C58 Xcla0/Xg2/out Xcla0/Xc3_b/b 1.16723f
C59 Xcla1/Xp0/a_14_12# a4 0.03774f
C60 Xgating/a_8_12# c4_low 0.06604f
C61 Xcla0/Xc4_b/a Xcla0/Xc4_b/a_8_12# 0.01736f
C62 Xcla0/Xpor0/in a0 0.00557f
C63 Xcla1/Xc3_b/a_8_60# Xcla1/Xc4_b/e 0.00564f
C64 Xcla1/Xp1/a_14_12# a5 0.03774f
C65 b1 Xcla0/Xg1/out 0.01666f
C66 Xcla0/Xg2/in gnd 0.00302f
C67 Xcla0/Xg3/out Xcla0/Xg23_b/a_8_60# 0
C68 vdd Xcla1/Xc2/in 0.03067f
C69 Xcla1/c0 Xcla1/Xg0/out 0.01503f
C70 Xcla1/Xc3_b/a_8_60# Xcla1/Xc3_b/a_35_60# 0
C71 gnd Xcla1/Xc4_b/b 0.03367f
C72 Xcla0/Xc4_b/c Xcla0/Xc4_b/a_8_12# 0.0082f
C73 Xcla1/Xs0/a_14_12# gnd 0.03015f
C74 Xcla0/Xs3/a_14_12# Xcla0/Xs3/a 0.03774f
C75 Xcla1/Xpor1/in Xcla1/Xpor1_b/a_15_60# 0
C76 Xcla0/Xs2/b Xcla0/Xs2/a 0.14676f
C77 cin0 Xcla0/Xs1/b 0.00368f
C78 vdd a0 2.50644f
C79 Xcla0/Xs1/a_14_12# Xcla0/Xs1/a 0.03774f
C80 s7 gnd 0.0232f
C81 Xcla0/Xc1/in Xcla0/Xs1/b 0.03872f
C82 Xcla1/Xg0/in gnd 0.00302f
C83 Xcla1/Xc3_b/a_15_12# Xcla1/Xc4_b/c 0.00255f
C84 a7 vdd 0.23912f
C85 Xcla1/c0 Xcla1/Xc2/in 0.03056f
C86 Xcla1/Xg3_b/a_15_12# gnd 0
C87 a2 vdd 2.50654f
C88 Xcla1/Xc2_b/a_8_60# Xcla1/Xc2/in 0.02117f
C89 Xcla1/Xpor3_b/a_15_60# vdd 0
C90 Xcla1/Xg2/out Xcla1/Xc4_b/b 0.00824f
C91 Xcla1/Xg1/out b5 0.01666f
C92 Xcla0/Xs0/a b0 0.1364f
C93 b2 Xcla0/Xs3/b 0.0522f
C94 b2 Xcla0/Xp23_b/a 0.00819f
C95 Xcla1/Xc4_b/e Xcla1/Xc4_b/a 0
C96 Xcla0/Xc3_b/a_8_60# Xcla0/Xc3_b/a_35_60# 0
C97 Xcla0/Xp01/in Xcla0/Xp01_b/a 0.06363f
C98 b2 Xcla0/Xc4_b/c 0.00772f
C99 Xcla0/Xs1/a_14_12# Xcla0/Xs1/b 0.17765f
C100 Xcla1/Xc3_b/a_8_12# gnd 0.04733f
C101 Xcla0/Xs2/b a1 0.01079f
C102 Xcla1/Xp23_b/a Xcla1/Xg23_b/a_8_60# 0.0055f
C103 b1 Xcla0/Xc4_b/c 0.00824f
C104 Xcla0/Xc3_b/a_15_12# gnd 0
C105 Xcla1/Xc4_b/a_35_60# Xcla1/Xc4_b/c 0.00471f
C106 Xcla1/Xp23_b/a gnd 0.04699f
C107 a5 Xcla1/Xg1/in 0.06363f
C108 Xcla0/Xs3/a_14_12# vdd 0.02732f
C109 Xcla1/Xs0/a a4 0.01823f
C110 a7 c8 0.03902f
C111 Xcla0/Xg2/out Xcla0/Xg23/in 0.00744f
C112 Xcla0/Xg0/out gnd 0.02591f
C113 a6 Xcla1/Xs2/a 0.01823f
C114 Xcla0/Xp01/in Xcla0/Xc1_b/b 0.06173f
C115 a7 Xcla1/Xp3/a_14_12# 0.03774f
C116 a6 vdd 2.50654f
C117 Xcla0/Xpor2/in Xcla0/Xc3_b/b 0.03872f
C118 gnd s1 0.0232f
C119 Xcla1/Xg2_b/a_15_12# gnd 0
C120 Xcla1/Xc1_b/b Xcla1/Xg0/out 0.54527f
C121 Xcla1/Xp01/in vdd 0.07209f
C122 Xcla1/Xc3/in vdd 0.03489f
C123 b7 Xcla1/Xpor3/in 0.02942f
C124 Xcla0/Xpor0/in cin0 0.00427f
C125 Xcla0/Xc4_b/c Xcla0/Xc4_b/a_8_60# 0.00719f
C126 gnd Xcla0/Xc4/in 0.00333f
C127 Xcla0/Xc4_b/e vdd 0.35735f
C128 c4_low a3 0.03902f
C129 Xcla1/Xp23_b/a Xcla1/Xg2/out 0.07268f
C130 Xcla1/Xp23_b/a_15_12# Xcla1/Xp23/in 0
C131 a4 vdd 2.9509f
C132 a3 Xcla0/Xg3/out 0.01618f
C133 Xcla0/Xc1_b/a_8_60# Xcla0/Xc1_b/b 0.0055f
C134 Xgating/a_23_12# Xgating/a_23_60# 0
C135 Xcla1/Xpor1/in gnd 0.04403f
C136 gnd Xcla1/Xg0/out 0.02591f
C137 Xcla0/Xg0/out Xcla0/Xg1/out 0.18146f
C138 Xcla0/Xg2/out Xcla0/Xg3/out 0.18146f
C139 vdd cin0 0.2507f
C140 Xcla1/c0 a6 0.00795f
C141 Xcla1/Xs1/a b5 0.1364f
C142 Xcla1/Xg3/in Xcla1/Xg3/out 0.03872f
C143 Xcla0/Xg0/in vdd 0.07209f
C144 b2 Xcla0/Xc3_b/b 1.46082f
C145 Xcla0/Xg01_b/a_15_12# gnd 0
C146 Xcla0/Xc4_b/a_35_60# Xcla0/Xc4_b/b 0.01325f
C147 Xcla0/Xc1/in vdd 0.0296f
C148 Xcla1/Xp01/in Xcla1/c0 0.00466f
C149 Xcla1/Xc3_b/b vdd 0.17901f
C150 Xcla0/Xg2_b/a_15_12# Xcla0/Xg2/in 0
C151 Xcla0/Xpor1/in vdd 0.0296f
C152 Xcla1/c0 a4 0.01011f
C153 gnd Xcla1/Xc2/in 0.02398f
C154 Xcla0/Xg23/in Xcla0/Xg3/out 0.02886f
C155 Xcla0/Xp0/a_14_12# a0 0.03774f
C156 s2 vdd 0.06488f
C157 Xcla0/Xc4_b/c Xcla0/Xc3_b/a_15_12# 0.00255f
C158 Xcla0/Xc3_b/a_8_60# vdd 0.01619f
C159 Xcla0/Xc4_b/e Xcla0/Xc2_b/a_8_60# 0.0055f
C160 Xcla0/Xs0/a_14_12# cin0 0.17765f
C161 gnd a0 0.01494f
C162 Xcla0/Xs1/a_14_12# vdd 0.02732f
C163 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4_b/b 0.00121f
C164 Xcla1/Xc3_b/b Xcla1/c0 0.00795f
C165 Xcla1/Xc4_b/c Xcla1/Xc4_b/b 0.46251f
C166 Xcla0/Xc2_b/a_8_60# cin0 0.0055f
C167 Xcla0/Xp01_b/a_15_12# cin0 0.00317f
C168 a6 Xcla1/Xs3/b 0.02561f
C169 a7 gnd 2.98025f
C170 gnd a2 0.01494f
C171 Xcla0/Xc4_b/a Xcla0/Xc4/in 0.20139f
C172 a1 Xcla0/Xg1/in 0.06363f
C173 c4_low Xcla0/Xg3/out 0.0235f
C174 Xcla1/Xc3/in Xcla1/Xs3/b 0.03629f
C175 vdd Xcla1/Xg3/in 0.07102f
C176 Xld_s5/out vdd 0.02947f
C177 Xcla1/Xs2/b Xcla1/Xc2/in 0.03751f
C178 Xcla0/Xc4_b/c Xcla0/Xc4/in 0.05378f
C179 b2 Xcla0/Xg2/out 0.01643f
C180 Xcla1/Xc2_b/a_15_12# gnd 0
C181 a6 Xcla1/Xpor2/in 0.00557f
C182 Xcla1/Xg0/in b4 0.06173f
C183 Xcla0/Xs1/a Xcla0/Xs2/b 0.01033f
C184 Xcla1/Xp23/in Xcla1/Xc4_b/b 0.03872f
C185 a5 Xcla1/Xpor1/in 0.00557f
C186 Xcla1/Xc3_b/a_8_12# Xcla1/Xc4_b/c 0.02153f
C187 Xcla1/Xc4_b/c Xcla1/Xc4_b/a_8_60# 0.00719f
C188 Xcla0/Xs3/a_14_12# gnd 0.01816f
C189 Xcla1/Xc1_b/b Xcla1/Xp01/in 0.06173f
C190 Xcla0/Xp01_b/a a1 0.05201f
C191 Xcla1/Xg01/in Xcla1/Xp01_b/a 0.03056f
C192 simd_mode vdd 0.13505f
C193 a6 gnd 0.01494f
C194 vdd b5 0.24943f
C195 Xcla0/Xg2/in Xcla0/Xg2/out 0.03751f
C196 Xcla0/Xs0/a a0 0.01823f
C197 Xcla1/Xc1_b/b a4 0.09693f
C198 Xcla1/Xp01/in gnd 0.00302f
C199 s0 cin0 0.1364f
C200 Xcla1/Xc3/in gnd 0.02415f
C201 Xcla1/Xg1/out Xcla1/Xp01_b/a 0.11682f
C202 Xcla0/Xg01/in Xcla0/Xp01_b/a 0.03056f
C203 Xcla1/Xc4_b/a Xcla1/Xc4/in 0.20139f
C204 Xcla0/Xc4_b/e gnd 0.05115f
C205 s3 Xcla0/Xs3/a_14_12# 0.0678f
C206 Xcla0/Xc1_b/a_15_12# cin0 0.00317f
C207 Xcla1/Xc3_b/b Xcla1/Xpor2/in 0.03872f
C208 a4 gnd 0.01475f
C209 Xcla0/Xp0/a_14_12# cin0 0.00839f
C210 Xcla0/Xs2/a_14_12# vdd 0.02732f
C211 gnd cin0 0.07396f
C212 Xcla0/Xc1_b/a_15_12# Xcla0/Xc1/in 0
C213 a2 Xcla0/Xs3/b 0.02561f
C214 Xcla1/c0 b5 0.00824f
C215 Xcla0/Xp23_b/a a2 0.00819f
C216 Xcla0/Xg0/in gnd 0.00302f
C217 Xcla0/Xp2/a_14_12# Xcla0/Xs2/a 0.0678f
C218 a6 Xcla1/Xg2/out 0.01614f
C219 Xcla0/Xc4_b/c a2 0.00772f
C220 Xcla0/Xc2/in Xcla0/Xc4_b/e 0.00744f
C221 Xcla1/Xc3_b/b gnd 0.03666f
C222 gnd Xcla0/Xc1/in 0.03555f
C223 Xcla1/Xp23_b/a Xcla1/Xp23/in 0.06363f
C224 Xcla1/Xc3/in Xcla1/Xg2/out 0.16389f
C225 Xcla0/Xpor1/in gnd 0.04403f
C226 Xcla1/Xc4_b/e vdd 0.35735f
C227 Xcla1/Xg2_b/a_15_12# Xcla1/Xg2/in 0
C228 Xcla0/Xc2/in cin0 0.03056f
C229 Xcla0/Xp01/in vdd 0.07209f
C230 Xld_c8/out vdd 0.02947f
C231 Xcla1/Xc3_b/a_35_60# vdd 0.03723f
C232 b4 Xcla1/Xg0/out 0.00819f
C233 s2 gnd 0.03794f
C234 Xcla0/Xs1/a_14_12# gnd 0.01816f
C235 Xcla1/Xc4_b/c Xcla1/Xc2/in 0.02115f
C236 Xcla0/Xs3/a_14_12# Xcla0/Xs3/b 0.17765f
C237 b2 Xcla0/Xpor2/in 0.01824f
C238 Xcla1/Xc3_b/b Xcla1/Xg2/out 1.16723f
C239 b7 Xcla1/Xg3/out 0.01666f
C240 b6 Xcla1/Xs2/a 0.1364f
C241 Xcla0/Xc1_b/a_8_60# vdd 0.01319f
C242 Xcla1/Xc4_b/e Xcla1/c0 1.02884f
C243 Xcla0/Xp01_b/a Xcla0/Xc1_b/b 0.07239f
C244 Xcla0/Xs1/a a1 0.01823f
C245 Xcla1/Xc4_b/e Xcla1/Xc2_b/a_8_60# 0.0055f
C246 b6 vdd 0.29838f
C247 Xcla0/Xc4_b/a Xcla0/Xc4_b/e 0
C248 Xcla1/c0 Xcla1/Xp01_b/a_15_12# 0.00317f
C249 Xcla1/Xc4_b/a Xcla1/Xc4_b/a_15_12# 0
C250 gnd Xcla1/Xg3/in 0.00243f
C251 Xcla0/Xpor3/in vdd 0.0296f
C252 gnd Xld_s5/out 0.02092f
C253 Xcla1/Xc4_b/a_35_60# Xcla1/Xc4_b/b 0.01325f
C254 c8 Xld_c8/out 0.03872f
C255 Xcla1/Xc1_b/a_15_12# Xcla1/Xc1/in 0
C256 Xld_s2/out vdd 0.02947f
C257 Xcla0/Xc4_b/e Xcla0/Xc4_b/c 0.67873f
C258 Xcla0/Xs0/a cin0 0.15686f
C259 Xcla0/Xc3_b/b a2 0.0967f
C260 Xcla0/Xp01/in Xcla0/Xp01_b/a_15_12# 0
C261 Xcla0/Xc4_b/a cin0 0
C262 Xcla1/Xc3_b/a_8_12# Xcla1/Xc3_b/a_15_12# 0.01498f
C263 Xcla0/Xg0_b/a_15_12# gnd 0
C264 Xcla0/Xc4_b/c cin0 0.03231f
C265 Xcla0/Xs2/b vdd 0.14788f
C266 b6 Xcla1/c0 0.00795f
C267 Xcla0/Xpor3_b/a_15_60# Xcla0/Xpor3/in 0
C268 Xcla1/Xpor0/in vdd 0.0296f
C269 Xcla1/Xc1/in Xcla1/Xs1/b 0.03872f
C270 Xcla0/Xc4_b/a_35_60# vdd 0.03728f
C271 Xcla1/Xp0/a_14_12# Xcla1/Xs1/b 0.00369f
C272 s7 Xcla1/Xs3/a 0.01823f
C273 simd_mode gnd 0.00226f
C274 Xcla1/Xg1/out Xcla1/Xg01/in 0.03797f
C275 gnd b5 0.05215f
C276 b7 vdd 0.24095f
C277 s4 Xcla1/Xs0/a_14_12# 0.0678f
C278 b2 Xcla0/Xg2/in 0.06173f
C279 Xcla1/Xc4_b/a_35_60# Xcla1/Xc4_b/a_8_60# 0
C280 Xcla0/Xc4_b/c Xcla0/Xc3_b/a_8_60# 0
C281 Xld_s4/out vdd 0.02947f
C282 a6 Xcla1/Xc4_b/c 0.00772f
C283 Xcla1/Xs1/a Xcla1/Xs1/b 0.14219f
C284 c4_low Xcla0/Xc4/in 0.03629f
C285 a6 Xcla1/Xp2/a_14_12# 0.03774f
C286 Xcla1/Xpor0/in Xcla1/c0 0.00427f
C287 Xcla1/Xc3/in Xcla1/Xc4_b/c 0.0315f
C288 Xcla0/Xp1/a_14_12# Xcla0/Xs2/b 0.01042f
C289 Xcla0/Xs2/a_14_12# gnd 0.03015f
C290 Xcla0/Xc3_b/b Xcla0/Xc4_b/e 0.00772f
C291 Xcla1/Xc4_b/e Xcla1/Xc1_b/b 0.00824f
C292 b6 Xcla1/Xs3/b 0.0522f
C293 Xcla0/Xg2/out a2 0.01614f
C294 vdd Xcla0/Xs2/a 0.21283f
C295 Xcla1/Xs2/b b5 0.02102f
C296 Xcla0/Xpor2_b/a_15_60# vdd 0
C297 Xcla1/Xg2/in a6 0.06363f
C298 Xcla0/Xc3_b/b cin0 0.00795f
C299 b7 c8 0.01684f
C300 Xcla1/Xc4_b/e gnd 0.05115f
C301 Xcla1/Xp01_b/a vdd 0.10128f
C302 b7 Xcla1/Xp3/a_14_12# 0.17765f
C303 gnd Xld_c8/out 0.02092f
C304 b4 a4 3.20104f
C305 Xcla0/Xp01/in gnd 0.00302f
C306 Xcla1/Xc3_b/b Xcla1/Xc4_b/c 0.23507f
C307 Xcla0/Xc4/in Xcla0/Xc4_b/a_8_12# 0.05213f
C308 gnd Xcla1/Xp01_b/a_15_12# 0
C309 Xcla0/Xpor0_b/a_15_60# Xcla0/Xpor0/in 0
C310 b6 Xcla1/Xpor2/in 0.01824f
C311 Xgating/a_23_60# vdd 0.05954f
C312 s6 Xcla1/Xs2/a_14_12# 0.0678f
C313 Xcla0/Xpor0_b/a_15_60# vdd 0
C314 Xcla1/c0 Xcla1/Xp01_b/a 0
C315 vdd a1 0.24721f
C316 Xcla1/Xc4_b/e Xcla1/Xg2/out 0.00801f
C317 b6 gnd 0.02979f
C318 Xcla0/Xp23/in Xcla0/Xc4_b/b 0.03872f
C319 Xcla1/Xs0/a Xcla1/Xs1/b 0.02716f
C320 Xcla1/Xc3_b/a_35_60# Xcla1/Xg2/out 0
C321 Xcla0/Xg0/out b0 0.00819f
C322 Xcla0/Xg01/in Xcla0/Xg01_b/a_8_60# 0.02117f
C323 Xcla0/Xpor3/in gnd 0.04403f
C324 Xcla1/Xc3_b/a_8_60# vdd 0.01619f
C325 a5 b5 3.17628f
C326 Xgating/a_8_12# simd_mode 0.08261f
C327 Xcla1/Xc4/in vdd 0.03492f
C328 Xcla1/Xpor3/in vdd 0.0296f
C329 Xcla0/Xg2/out Xcla0/Xc4_b/e 0.00801f
C330 vdd Xcla0/Xg1/in 0.07102f
C331 Xcla1/c0 Xgating/a_23_60# 0.03751f
C332 gnd Xld_s2/out 0.02092f
C333 Xcla1/Xg23/in Xcla1/Xc4_b/a 0.03872f
C334 Xcla1/Xc3_b/b Xcla1/Xp23/in 0.04083f
C335 Xcla0/Xg01/in vdd 0.03067f
C336 Xcla0/Xpor1/in Xcla0/Xpor1_b/a_15_60# 0
C337 Xcla0/Xs3/a Xcla0/Xp3/a_14_12# 0.0678f
C338 Xcla1/Xc4_b/a_8_60# Xcla1/Xc4_b/b 0.00689f
C339 Xcla1/Xc1_b/b Xcla1/Xpor0/in 0.03872f
C340 Xcla0/Xg2/out cin0 0.00824f
C341 gnd Xcla0/Xs2/b 0.06209f
C342 b6 Xcla1/Xg2/out 0.01643f
C343 Xcla1/Xs1/b vdd 0.17217f
C344 Xcla1/Xc1_b/a_15_12# Xcla1/c0 0.00317f
C345 Xcla1/Xpor0/in Xcla1/Xpor0_b/a_15_60# 0
C346 Xcla1/Xc3_b/a_8_60# Xcla1/c0 0.0055f
C347 Xcla1/Xpor0/in gnd 0.05599f
C348 Xcla1/Xs2/a_14_12# Xcla1/Xs2/a 0.03774f
C349 Xcla0/Xp1/a_14_12# a1 0.03774f
C350 Xcla0/Xs1/a Xcla0/Xs1/b 0.14219f
C351 Xcla0/Xp01_b/a Xcla0/Xg01_b/a_8_60# 0.0055f
C352 Xcla1/Xs2/a_14_12# vdd 0.02732f
C353 Xcla0/Xs3/a_14_12# c4_low 0.00834f
C354 vdd Xcla0/Xc4_b/b 0.12417f
C355 c8 Xcla1/Xc4/in 0.03629f
C356 Xcla0/Xc2/in Xcla0/Xs2/b 0.03751f
C357 b7 gnd 0.04358f
C358 Xcla0/Xp01_b/a vdd 0.10128f
C359 Xcla1/Xc4_b/a vdd 0.0493f
C360 Xcla0/Xpor2/in a2 0.00557f
C361 Xcla1/Xc4_b/e a5 0.00763f
C362 gnd Xld_s4/out 0.02092f
C363 Xcla0/Xpor0/in Xcla0/Xc1_b/b 0.03872f
C364 Xcla1/Xc4_b/c b5 0.00824f
C365 Xcla1/c0 Xcla1/Xg0_b/a_15_12# 0.00317f
C366 a7 Xcla1/Xs3/a 0.01823f
C367 Xcla1/c0 Xcla1/Xs1/b 0.00368f
C368 Xcla1/Xc1/in Xcla1/Xc1_b/a_8_60# 0.02117f
C369 b3 Xcla0/Xpor3/in 0.02942f
C370 vdd Xcla0/Xp3/a_14_12# 0.02732f
C371 Xcla0/Xg1_b/a_15_12# Xcla0/Xg1/in 0
C372 a0 b0 3.20104f
C373 Xcla1/Xc1_b/b Xcla1/Xp01_b/a 0.07239f
C374 vdd Xcla0/Xc1_b/b 0.25192f
C375 Xcla1/Xg01/in vdd 0.03067f
C376 Xcla1/c0 Xcla1/Xc4_b/a 0
C377 Xcla0/Xp23_b/a Xcla0/Xpor3/in 0.03872f
C378 b2 a2 3.20104f
C379 gnd Xcla0/Xs2/a 0.01771f
C380 Xcla1/Xg0/in Xcla1/Xg0/out 0.03751f
C381 Xcla1/Xs1/a_14_12# Xcla1/Xs1/b 0.17765f
C382 Xgating/a_23_12# gnd 0
C383 Xcla1/Xp01_b/a gnd 0.04699f
C384 Xcla1/Xg1/out vdd 0.11154f
C385 Xcla0/Xc4_b/e Xcla0/Xc4_b/a_8_12# 0.0055f
C386 Xcla1/Xg01_b/a_8_60# Xcla1/Xg0/out 0.0055f
C387 Xcla1/Xc4_b/e Xcla1/Xc4_b/a_8_12# 0.0055f
C388 Xcla1/Xc4_b/e Xcla1/Xc4_b/c 0.67873f
C389 Xcla0/Xc4_b/c Xcla0/Xs2/b 0
C390 Xgating/a_23_60# gnd 0.00278f
C391 Xcla0/Xc4_b/a Xcla0/Xc4_b/a_35_60# 0
C392 Xcla1/Xc3_b/a_35_60# Xcla1/Xc4_b/c 0
C393 Xcla1/Xp0/a_14_12# Xcla1/Xs0/a 0.0678f
C394 cin0 Xcla0/Xc4_b/a_8_12# 0.00564f
C395 Xcla0/Xg2/in a2 0.06363f
C396 Xcla0/Xc4_b/a_35_60# Xcla0/Xc4_b/c 0.00471f
C397 Xcla1/Xc4_b/e b4 0.00795f
C398 gnd a1 2.98806f
C399 Xcla0/Xp2/a_14_12# vdd 0.02732f
C400 Xcla1/Xc1_b/a_15_12# gnd 0
C401 Xld_s3/out vdd 0.02947f
C402 Xcla1/Xs3/a_14_12# vdd 0.02732f
C403 Xcla0/Xs1/a vdd 0.21276f
C404 Xcla1/Xpor3/in gnd 0.04403f
C405 gnd Xcla1/Xc4/in 0.00333f
C406 gnd Xcla0/Xg1/in 0.00243f
C407 Xcla1/Xc1/in vdd 0.0296f
C408 gnd Xcla0/Xg01/in 0.02398f
C409 b6 Xcla1/Xc4_b/c 0.00772f
C410 Xcla1/Xp0/a_14_12# vdd 0.02732f
C411 b2 Xcla0/Xc4_b/e 0.00772f
C412 Xcla0/Xc4_b/e b1 0.00801f
C413 b6 Xcla1/Xp2/a_14_12# 0.17765f
C414 Xcla0/Xc4_b/e b0 0.00795f
C415 a1 Xcla0/Xg1/out 0.01618f
C416 Xcla1/Xg0_b/a_15_12# gnd 0
C417 b2 cin0 0.00795f
C418 gnd Xcla1/Xs1/b 0.03378f
C419 Xcla0/Xs3/b Xcla0/Xs2/a 0.01789f
C420 Xcla1/Xs1/a vdd 0.21276f
C421 b1 cin0 0.00824f
C422 Xcla1/Xg23/in Xcla1/Xg3/out 0.02886f
C423 cin0 b0 0.02022f
C424 Xcla0/Xg01/in Xcla0/Xg1/out 0.03797f
C425 Xcla0/Xg1/in Xcla0/Xg1/out 0.03872f
C426 vdd Xcla0/Xs1/b 0.17217f
C427 a6 Xcla1/Xc4_b/b 0.00795f
C428 b6 Xcla1/Xg2/in 0.06173f
C429 Xcla0/Xg0/out a0 0.00819f
C430 Xcla0/Xg0/in b0 0.06173f
C431 c8 Xcla1/Xs3/a_14_12# 0.00834f
C432 Xcla1/c0 Xcla1/Xc1/in 0.03865f
C433 Xcla1/Xs2/a_14_12# gnd 0.03015f
C434 Xcla1/Xp0/a_14_12# Xcla1/c0 0.00839f
C435 vdd Xcla0/Xc3_b/a_35_60# 0.03723f
C436 Xcla1/Xg23/in Xcla1/Xg23_b/a_15_12# 0
C437 gnd Xcla0/Xc4_b/b 0.03367f
C438 Xcla0/Xp1/a_14_12# Xcla0/Xs1/a 0.0678f
C439 Xcla0/Xpor1/in b1 0.02942f
C440 gnd Xcla0/Xp01_b/a 0.04699f
C441 Xcla1/Xp23_b/a a7 0.05201f
C442 Xcla1/Xc4_b/a gnd 0.02369f
C443 a5 Xcla1/Xp01_b/a 0.05201f
C444 simd_mode c4_low 0.04201f
C445 Xcla0/Xc4_b/e Xcla0/Xc4_b/a_8_60# 0.00564f
C446 Xld_s5/out s5 0.03872f
C447 Xcla1/Xc1_b/a_8_60# vdd 0.01319f
C448 Xld_s1/out vdd 0.02947f
C449 Xcla1/Xpor0/in b4 0.01824f
C450 Xcla0/Xc4_b/a_8_60# cin0 0.0055f
C451 gnd Xcla0/Xp3/a_14_12# 0.01816f
C452 Xgating/a_8_12# Xgating/a_23_60# 0.00234f
C453 Xcla1/Xp1/a_14_12# b5 0.17765f
C454 Xcla0/Xs3/a vdd 0.21276f
C455 vdd Xcla1/Xg3/out 0.11191f
C456 gnd Xcla0/Xc1_b/b 0.03795f
C457 s6 Xcla1/Xs2/a 0.01823f
C458 Xcla0/Xc4_b/c a1 0.00786f
C459 Xcla1/Xc3_b/b Xcla1/Xc4_b/b 0.00795f
C460 Xcla0/Xp01_b/a Xcla0/Xg1/out 0.11682f
C461 a3 Xcla0/Xpor3/in 0.00557f
C462 Xcla1/Xs3/a_14_12# Xcla1/Xs3/b 0.17765f
C463 s6 vdd 0.06488f
C464 Xcla1/Xg0/in a4 0.06363f
C465 Xcla1/Xg01/in gnd 0.02398f
C466 Xcla1/Xs2/a_14_12# Xcla1/Xs2/b 0.17765f
C467 Xcla1/Xc4_b/a_15_12# gnd 0
C468 vdd Xcla0/Xp23/in 0.07102f
C469 Xcla1/Xs1/a_14_12# Xcla1/Xs1/a 0.03774f
C470 Xld_s7/out vdd 0.02947f
C471 Xcla1/Xg23/in vdd 0.0296f
C472 Xcla1/c0 Xcla1/Xc1_b/a_8_60# 0.0055f
C473 Xcla0/Xc4_b/c Xcla0/Xg01/in 0.03751f
C474 Xcla1/Xc3/in Xcla1/Xc3_b/a_8_12# 0.05213f
C475 Xcla1/Xg1/out gnd 0.31535f
C476 Xcla1/Xp23_b/a a6 0.00819f
C477 Xcla1/Xs0/a vdd 0.21283f
C478 Xcla0/Xc3_b/a_8_12# gnd 0.04733f
C479 vdd Xcla0/Xpor0/in 0.0296f
C480 Xcla0/Xc4_b/a Xcla0/Xc4_b/b 0.00895f
C481 Xcla0/Xc4_b/a_15_12# gnd 0
C482 Xcla0/Xc4_b/e Xcla0/Xg0/out 0.01279f
C483 Xcla1/Xc1_b/b Xcla1/Xc1/in 0.00744f
C484 b4 Xcla1/Xp01_b/a 0.00819f
C485 Xcla1/Xc3_b/b Xcla1/Xc3_b/a_8_12# 0.00121f
C486 vdd Xcla0/Xg01_b/a_8_60# 0.01319f
C487 Xcla0/Xp2/a_14_12# gnd 0.03015f
C488 Xcla1/Xs2/a vdd 0.21283f
C489 Xcla0/Xc4_b/c Xcla0/Xc4_b/b 0.46251f
C490 gnd Xld_s3/out 0.02092f
C491 Xcla1/Xs3/a_14_12# gnd 0.01816f
C492 Xcla1/c0 Xcla1/Xs0/a 0.15686f
C493 Xcla0/Xs1/a gnd 0.0028f
C494 Xcla0/Xg0/out cin0 0.01503f
C495 b3 Xcla0/Xp3/a_14_12# 0.17765f
C496 Xcla1/Xp23_b/a Xcla1/Xc3_b/b 0.07239f
C497 Xcla1/Xg1/in b5 0.0512f
C498 Xcla0/Xg0/in Xcla0/Xg0/out 0.03751f
C499 Xcla1/Xc1/in gnd 0.03555f
C500 Xcla0/Xc3_b/a_8_12# Xcla0/Xc3/in 0.05213f
C501 Xcla1/Xc2_b/a_15_12# Xcla1/Xc2/in 0
C502 Xcla1/Xp0/a_14_12# gnd 0.03015f
C503 Xcla1/Xp01/in Xcla1/Xg0/out 0
C504 Xcla0/Xg0/out Xcla0/Xc1/in 0.02112f
C505 Xcla1/Xc3_b/a_8_60# Xcla1/Xc4_b/c 0
C506 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4/in 0.05213f
C507 Xcla1/Xc4_b/c Xcla1/Xc4/in 0.05378f
C508 a4 Xcla1/Xg0/out 0.00819f
C509 Xcla1/Xg3_b/a_15_12# Xcla1/Xg3/in 0
C510 s3 Xld_s3/out 0.03872f
C511 Xcla0/Xpor3_b/a_15_60# vdd 0
C512 Xcla0/Xp0/a_14_12# Xcla0/Xs1/b 0.00369f
C513 Xcla1/Xs1/a gnd 0.0028f
C514 Xcla1/c0 vdd 0.29566f
C515 Xcla1/Xc2_b/a_8_60# vdd 0.01319f
C516 Xcla0/Xs0/a_14_12# vdd 0.02732f
C517 gnd Xcla0/Xs1/b 0.03378f
C518 Xcla1/Xg01_b/a_15_12# Xcla1/Xg01/in 0
C519 c8 vdd 0.0712f
C520 Xcla1/Xpor1_b/a_15_60# vdd 0
C521 Xcla1/Xc1_b/b Xcla1/Xc1_b/a_8_60# 0.0055f
C522 Xcla1/Xp3/a_14_12# vdd 0.02732f
C523 Xcla0/Xc2_b/a_8_60# vdd 0.01319f
C524 Xcla0/Xp1/a_14_12# vdd 0.02732f
C525 Xcla0/Xs1/a_14_12# s1 0.0678f
C526 a5 Xcla1/Xg1/out 0.01618f
C527 Xcla1/Xs1/a_14_12# vdd 0.02732f
C528 Xcla0/Xc4_b/a Xcla0/Xc4_b/a_15_12# 0
C529 Xcla0/Xc4_b/e a0 0.00795f
C530 Xcla0/Xc4_b/c Xcla0/Xc3_b/a_8_12# 0.02153f
C531 Xcla0/Xc3_b/b Xcla0/Xc4_b/b 0.00795f
C532 Xld_s1/out gnd 0.02092f
C533 b4 Xcla1/Xs1/b 0.01295f
C534 Xcla1/Xg23_b/a_8_60# Xcla1/Xg3/out 0
C535 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4_b/a 0.01736f
C536 Xcla1/c0 Xcla1/Xc2_b/a_8_60# 0.0055f
C537 Xcla1/Xc4_b/a Xcla1/Xc4_b/c 0.15328f
C538 Xcla1/Xs1/a Xcla1/Xs2/b 0.01033f
C539 gnd Xcla1/Xg1_b/a_15_12# 0
C540 Xcla0/Xp2/a_14_12# Xcla0/Xs3/b 0
C541 Xcla0/Xs3/a gnd 0.0028f
C542 gnd Xcla1/Xg3/out 0.0481f
C543 cin0 a0 0.01011f
C544 Xcla0/Xc3_b/a_35_60# Xcla0/Xc3/in 0.03718f
C545 Xcla1/Xs2/a Xcla1/Xs3/b 0.01789f
C546 Xcla1/Xg23_b/a_8_60# Xcla1/Xg23/in 0.02117f
C547 Xcla0/Xg0/in a0 0.06363f
C548 Xcla0/Xc4_b/e a2 0.00772f
C549 s6 gnd 0.03794f
C550 Xcla1/Xs3/b vdd 0.18107f
C551 gnd Xcla0/Xp23/in 0.00262f
C552 Xcla1/Xp3/a_14_12# c8 0.00834f
C553 Xcla1/Xc4_b/e Xcla1/Xc4_b/b 0.01061f
C554 gnd Xcla1/Xg23_b/a_15_12# 0
C555 Xld_s7/out gnd 0.02092f
C556 Xcla1/Xg23/in gnd 0.02358f
C557 a2 cin0 0.00795f
C558 Xcla1/Xc4_b/c Xcla1/Xg01/in 0.03751f
C559 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4_b/a_15_12# 0.01498f
C560 s3 Xcla0/Xs3/a 0.01823f
C561 Xcla1/Xs0/a gnd 0.01771f
C562 Xcla0/Xs0/a Xcla0/Xs1/b 0.02716f
C563 Xcla1/Xg2/out Xcla1/Xg3/out 0.18146f
C564 Xcla1/Xpor2/in vdd 0.0296f
C565 b7 Xcla1/Xs3/a 0.1364f
C566 gnd Xcla0/Xpor0/in 0.05599f
C567 s0 vdd 0.04407f
C568 Xcla1/Xc1_b/b vdd 0.25192f
C569 b1 Xcla0/Xs2/b 0.02102f
C570 Xgating/a_23_60# c4_low 0.01536f
C571 Xcla1/Xg23_b/a_8_60# vdd 0.01319f
C572 s6 Xcla1/Xs2/b 0.1364f
C573 b6 Xcla1/Xc4_b/b 0.00795f
C574 c8 Xcla1/Xs3/b 0.00678f
C575 Xcla1/Xg23/in Xcla1/Xg2/out 0.00744f
C576 a5 Xcla1/Xs1/a 0.01823f
C577 Xcla0/Xc3_b/b Xcla0/Xc3_b/a_8_12# 0.00121f
C578 Xcla0/Xp0/a_14_12# vdd 0.02732f
C579 Xcla1/Xpor0_b/a_15_60# vdd 0
C580 Xcla0/Xg2/out Xcla0/Xc4_b/b 0.00824f
C581 Xcla0/Xc4_b/c Xcla0/Xc3_b/a_35_60# 0
C582 gnd Xcla1/Xs2/a 0.01771f
C583 s4 Xld_s4/out 0.04215f
C584 Xcla0/Xg3/in vdd 0.07102f
C585 Xcla1/Xc4_b/e Xcla1/Xc3_b/a_8_12# 0.0055f
C586 gnd vdd 0.28324f
C587 Xcla1/Xc4_b/e Xcla1/Xc4_b/a_8_60# 0.00564f
C588 Xcla1/Xpor1/in b5 0.02942f
C589 b3 Xcla0/Xs3/a 0.1364f
C590 Xcla0/Xpor2/in Xcla0/Xpor2_b/a_15_60# 0
C591 a3 Xcla0/Xp3/a_14_12# 0.03774f
C592 s0 Xcla0/Xs0/a_14_12# 0.0678f
C593 Xcla1/Xc1_b/b Xcla1/c0 0.07753f
C594 Xcla0/Xs3/a Xcla0/Xs3/b 0.14219f
C595 Xcla1/Xc3_b/b a6 0.0967f
C596 Xcla0/Xg1/out Xcla0/Xg01_b/a_8_60# 0
C597 Xcla0/Xc2/in vdd 0.03067f
C598 Xcla0/Xc4_b/e cin0 1.02884f
C599 a7 Xcla1/Xg3/in 0.06363f
C600 Xcla0/Xp01/in Xcla0/Xg0/out 0
C601 s3 vdd 0.06784f
C602 Xcla0/Xp23_b/a Xcla0/Xp23/in 0.06363f
C603 vdd Xcla0/Xg1/out 0.11154f
C604 Xcla1/Xc3_b/b Xcla1/Xc3/in 0.0638f
C605 Xcla1/c0 gnd 0.07458f
C606 vdd Xcla0/Xc3/in 0.03489f
C607 Xcla0/Xs0/a_14_12# gnd 0.03015f
C608 Xcla1/Xg2/out vdd 0.68322f
C609 Xcla0/Xc4_b/a_35_60# Xcla0/Xc4_b/a_8_60# 0
C610 Xcla1/Xs2/b Xcla1/Xs2/a 0.14676f
C611 b2 Xcla0/Xs2/a 0.1364f
C612 Xcla1/Xs2/b vdd 0.14788f
C613 c8 gnd 0.05093f
C614 Xcla1/Xc4_b/a_35_60# Xcla1/Xc4/in 0.03718f
C615 Xcla0/Xg0/in cin0 0.00466f
C616 Xcla1/Xp0/a_14_12# b4 0.17765f
C617 Xcla1/Xp3/a_14_12# gnd 0.01816f
C618 Xcla0/Xp1/a_14_12# gnd 0.01816f
C619 gnd Xcla0/Xp01_b/a_15_12# 0
C620 Xcla1/Xp23_b/a b6 0.00819f
C621 Xcla0/Xc1/in cin0 0.03865f
C622 Xcla0/Xg0/out Xcla0/Xc1_b/a_8_60# 0.00613f
C623 Xcla1/Xc4_b/e Xcla1/Xg0/out 0.01279f
C624 Xcla0/Xc4_b/e Xcla0/Xc3_b/a_8_60# 0.00564f
C625 Xcla1/Xs1/a_14_12# gnd 0.01816f
C626 Xcla0/Xc3_b/b Xcla0/Xc3_b/a_35_60# 0.00567f
C627 Xcla0/Xg1_b/a_15_12# gnd 0
C628 Xcla1/c0 Xcla1/Xg2/out 0.00824f
C629 b3 vdd 0.24943f
C630 Xcla0/Xc2/in Xcla0/Xc2_b/a_8_60# 0.02117f
C631 Xcla0/Xc3_b/a_8_60# cin0 0.0055f
C632 Xcla0/Xs0/a vdd 0.21283f
C633 Xcla0/Xc4_b/a vdd 0.0493f
C634 Xcla0/Xs3/b vdd 0.18107f
C635 Xcla0/Xp23_b/a vdd 0.10128f
C636 gnd Xcla1/Xs3/b 0.02241f
C637 c4_low Xcla0/Xp3/a_14_12# 0.00834f
C638 Xcla1/Xc4_b/e Xcla1/Xc2/in 0.00744f
C639 Xcla0/Xg23_b/a_15_12# gnd 0
C640 b1 a1 3.17628f
C641 Xcla1/Xs1/b s5 0.1364f
C642 Xcla0/Xc4_b/c vdd 0.22164f
C643 Xcla1/Xc4_b/a Xcla1/Xc4_b/a_35_60# 0
C644 Xcla0/Xc4_b/a_8_12# Xcla0/Xc4_b/b 0.00121f
C645 a5 vdd 0.24721f
C646 Xgating/a_8_12# vdd 0.04989f
C647 b1 Xcla0/Xg1/in 0.0512f
C648 Xcla0/Xc3_b/b Xcla0/Xp23/in 0.04083f
C649 Xcla1/Xp23_b/a b7 0.52914f
C650 Xcla0/Xs0/a Xcla0/Xs0/a_14_12# 0.03774f
C651 Xcla0/Xg23_b/a_8_60# vdd 0.01319f
C652 Xcla1/Xpor2/in gnd 0.05599f
C653 s0 gnd 0.03794f
C654 Xcla1/Xc1_b/b gnd 0.03795f
C655 Xcla0/Xc4_b/a_35_60# Xcla0/Xc4/in 0.03718f
C656 Xcla0/Xg0_b/a_15_12# cin0 0.00317f
C657 gnd Xcla0/Xc1_b/a_15_12# 0
C658 a5 Xcla1/c0 0.00786f
C659 Xcla0/Xg2/out Xcla0/Xc3_b/a_35_60# 0
C660 Xcla0/Xg0/in Xcla0/Xg0_b/a_15_12# 0
C661 Xcla0/Xp0/a_14_12# gnd 0.03015f
C662 Xcla1/Xg01_b/a_8_60# Xcla1/Xp01_b/a 0.0055f
C663 Xcla0/Xc4_b/c Xcla0/Xc2_b/a_8_60# 0.00614f
C664 b2 Xcla0/Xc4_b/b 0.00795f
C665 Xcla0/Xg3/in gnd 0.00243f
C666 Xcla1/Xc4_b/b Xcla1/Xc4/in 0.06645f
C667 Xcla1/Xs0/a b4 0.1364f
C668 Xcla0/Xc2_b/a_15_12# gnd 0
C669 b1 Xcla0/Xp01_b/a 0.52914f
C670 Xcla0/Xp01_b/a b0 0.00819f
C671 Xcla1/Xc4_b/c vdd 0.22164f
C672 Xcla0/Xs3/a a3 0.01823f
C673 Xcla0/Xc3_b/b vdd 0.17901f
C674 Xcla1/Xp2/a_14_12# Xcla1/Xs2/a 0.0678f
C675 Xcla1/Xg23_b/a_8_60# Xcla1/Xg2/out 0.0055f
C676 Xcla1/Xp2/a_14_12# vdd 0.02732f
C677 Xcla0/Xc2/in gnd 0.02398f
C678 Xld_s0/out vdd 0.02947f
C679 Xcla0/Xc2/in Xcla0/Xc2_b/a_15_12# 0
C680 Xcla0/Xc4_b/a_15_12# Xcla0/Xc4_b/a_8_12# 0.01498f
C681 s3 gnd 0.0232f
C682 Xcla1/Xc4_b/e a6 0.00772f
C683 gnd Xcla0/Xg1/out 0.31535f
C684 b4 vdd 0.29838f
C685 gnd Xcla0/Xc3/in 0.02415f
C686 gnd Xcla1/Xg2/out 0.02591f
C687 Xcla1/Xc4_b/e Xcla1/Xp01/in 0.03751f
C688 Xcla0/Xc1_b/b b0 1.34559f
C689 Xcla1/Xs2/b gnd 0.06209f
C690 Xcla0/Xc4_b/a_8_60# Xcla0/Xc4_b/b 0.00689f
C691 Xcla1/Xc4_b/a_8_12# Xcla1/c0 0.00564f
C692 Xcla1/Xc3_b/a_35_60# Xcla1/Xc3/in 0.03718f
C693 Xcla1/Xg0/in Xcla1/Xg0_b/a_15_12# 0
C694 Xcla1/Xg2/in vdd 0.07209f
C695 Xcla1/Xc4_b/a Xcla1/Xc4_b/b 0.00895f
C696 Xcla1/Xp01/in Xcla1/Xp01_b/a_15_12# 0
C697 Xcla0/Xp01/in Xcla0/Xc4_b/e 0.03751f
C698 Xcla1/c0 Xcla1/Xc4_b/c 0.03231f
C699 Xcla0/Xp23_b/a_15_12# Xcla0/Xp23/in 0
C700 Xcla1/Xc4_b/e a4 0.00795f
C701 Xcla1/Xc2_b/a_8_60# Xcla1/Xc4_b/c 0.00614f
C702 Xcla0/Xs0/a s0 0.01823f
C703 Xcla0/Xpor1_b/a_15_60# vdd 0
C704 Xcla1/Xp01_b/a Xcla1/Xg0/out 0.08308f
C705 Xcla1/Xpor1/in Xcla1/Xp01_b/a 0.03872f
C706 Xcla1/Xp23/in vdd 0.07102f
C707 Xcla1/Xg1/out Xcla1/Xg1/in 0.03872f
C708 Xcla1/Xp23_b/a Xcla1/Xpor3/in 0.03872f
C709 Xcla1/Xp1/a_14_12# Xcla1/Xs1/a 0.0678f
C710 Xcla0/Xs0/a Xcla0/Xp0/a_14_12# 0.0678f
C711 Xcla0/Xp01/in cin0 0.00466f
C712 b6 a6 3.20104f
C713 Xcla1/Xs3/a Xcla1/Xs3/a_14_12# 0.03774f
C714 Xcla1/c0 b4 0.02022f
C715 b3 Xcla0/Xg3/in 0.0512f
C716 s2 Xcla0/Xs2/a_14_12# 0.0678f
C717 b3 gnd 0.05215f
C718 Xcla1/Xc4_b/e Xcla1/Xc3_b/b 0.00772f
C719 b7 a7 3.17628f
C720 Xcla0/Xs0/a gnd 0.01771f
C721 Xcla0/Xg0/out Xcla0/Xg01/in 0.00744f
C722 Xcla1/Xc3_b/a_35_60# Xcla1/Xc3_b/b 0.00567f
C723 Xcla0/Xc4_b/a gnd 0.02369f
C724 a3 vdd 0.24721f
C725 gnd Xcla0/Xs3/b 0.02241f
C726 Xcla0/Xp23_b/a gnd 0.04699f
C727 b2 Xcla0/Xp2/a_14_12# 0.17765f
C728 c4_low Xcla0/Xs3/a 0.00708f
C729 Xcla0/Xg2/out vdd 0.68322f
C730 s6 Xld_s6/out 0.04215f
C731 Xcla0/Xc4_b/c gnd 0.05464f
C732 Xcla1/Xs1/a s5 0.01823f
C733 Xcla0/Xc1_b/a_8_60# cin0 0.0055f
C734 Xcla1/Xg01_b/a_15_12# gnd 0
C735 a5 gnd 2.98806f
C736 Xcla0/Xs1/a b1 0.1364f
C737 Xgating/a_8_12# gnd 0.02335f
C738 Xcla0/Xc1_b/a_8_60# Xcla0/Xc1/in 0.02117f
C739 b6 Xcla1/Xc3_b/b 1.46082f
C740 Xcla1/Xp2/a_14_12# Xcla1/Xs3/b 0
C741 a2 Xcla0/Xs2/a 0.01823f
C742 Xcla0/Xc2/in Xcla0/Xc4_b/c 0.02115f
C743 s3 Xcla0/Xs3/b 0.1364f
C744 Xcla0/Xg0/out Xcla0/Xp01_b/a 0.08308f
C745 Xcla0/Xg01_b/a_15_12# Xcla0/Xg01/in 0
C746 Xcla0/Xs3/b Xcla0/Xc3/in 0.03629f
C747 Xcla0/Xg23/in vdd 0.0296f
C748 Xcla1/Xg01_b/a_8_60# Xcla1/Xg01/in 0.02117f
C749 Xcla0/Xc4_b/c Xcla0/Xc3/in 0.0315f
C750 Xcla0/Xg2_b/a_15_12# gnd 0
C751 Xcla1/Xpor2_b/a_15_60# vdd 0
C752 Xcla0/Xc4/in Xcla0/Xc4_b/b 0.06645f
C753 Xcla1/Xpor0/in a4 0.00557f
C754 Xcla1/Xg01_b/a_8_60# Xcla1/Xg1/out 0
C755 Xcla0/Xs1/b b0 0.01295f
C756 a5 Xcla1/Xs2/b 0.01079f
C757 s2 Xld_s2/out 0.04215f
C758 s7 Xcla1/Xs3/a_14_12# 0.0678f
C759 Xld_s6/out vdd 0.02947f
C760 Xcla0/Xg0/out Xcla0/Xc1_b/b 0.54527f
C761 s0 Xld_s0/out 0.04215f
C762 c4_low vdd 0.25553f
C763 Xcla1/Xc4_b/a_8_12# gnd 0.0355f
C764 b3 Xcla0/Xp23_b/a 0.52914f
C765 Xcla0/Xg3/out vdd 0.11191f
C766 Xcla1/Xc1_b/b b4 1.34559f
C767 Xcla1/Xc4_b/c gnd 0.05464f
C768 Xcla0/Xc3_b/b gnd 0.03666f
C769 Xcla0/Xc3_b/a_8_12# Xcla0/Xc3_b/a_15_12# 0.01498f
C770 s2 Xcla0/Xs2/b 0.1364f
C771 Xcla1/Xp2/a_14_12# gnd 0.03015f
C772 Xcla0/Xc4_b/a Xcla0/Xc4_b/c 0.15328f
C773 a7 Xcla1/Xpor3/in 0.00557f
C774 Xld_s0/out gnd 0.02092f
C775 Xcla1/Xc4_b/e b5 0.00801f
C776 Xcla1/Xp1/a_14_12# vdd 0.02732f
C777 b4 gnd 0.02979f
C778 Xcla1/Xpor3_b/a_15_60# Xcla1/Xpor3/in 0
C779 Xcla1/Xg1/in Xcla1/Xg1_b/a_15_12# 0
C780 Xcla1/Xc4_b/a_35_60# vdd 0.03728f
C781 Xcla1/Xp01/in Xcla1/Xp01_b/a 0.06363f
C782 Xcla1/Xg01/in Xcla1/Xg0/out 0.00744f
C783 Xcla1/Xg2/in gnd 0.00302f
C784 s4 Xcla1/Xs0/a 0.01823f
C785 a4 Xcla1/Xp01_b/a 0.00819f
C786 Xcla1/Xc4_b/c Xcla1/Xg2/out 0.19204f
C787 Xcla0/Xp01_b/a a0 0.00819f
C788 Xcla0/Xc3_b/b Xcla0/Xc3/in 0.0638f
C789 Xcla0/Xg23_b/a_8_60# Xcla0/Xp23_b/a 0.0055f
C790 vdd s5 0.06784f
C791 Xcla1/Xs2/b Xcla1/Xc4_b/c 0
C792 Xcla1/Xg1/out Xcla1/Xg0/out 0.18146f
C793 Xcla0/Xpor2/in vdd 0.0296f
C794 Xcla1/Xp23/in gnd 0.00262f
C795 Xcla0/Xg23_b/a_15_12# Xcla0/Xg23/in 0
C796 Xcla1/Xs3/a vdd 0.21276f
C797 a2 Xcla0/Xc4_b/b 0.00795f
C798 Xcla0/Xs1/a s1 0.01823f
C799 Xcla0/Xc4_b/e a1 0.00763f
C800 Xcla0/Xg3/in a3 0.06363f
C801 a3 gnd 2.98806f
C802 s4 vdd 0.06488f
C803 b7 Xcla1/Xg3/in 0.0512f
C804 Xcla0/Xc1_b/b a0 0.09693f
C805 Xcla0/Xpor0/in b0 0.01824f
C806 s2 Xcla0/Xs2/a 0.01823f
C807 Xcla1/Xg2/in Xcla1/Xg2/out 0.03751f
C808 Xcla0/Xg2/out gnd 0.02591f
C809 Xcla0/Xg3/in Xcla0/Xg3_b/a_15_12# 0
C810 Xcla0/Xg3_b/a_15_12# gnd 0
C811 b2 vdd 0.29838f
C812 cin0 a1 0.00786f
C813 b1 vdd 0.24943f
C814 s7 Xld_s7/out 0.03872f
C815 Xcla1/Xg1/in vdd 0.07102f
C816 vdd b0 0.29838f
C817 Xcla0/Xc3_b/b Xcla0/Xp23_b/a 0.07239f
C818 Xcla0/Xp23_b/a_15_12# gnd 0
C819 Xcla1/Xs0/a Xcla1/Xs0/a_14_12# 0.03774f
C820 Xcla1/Xc1/in Xcla1/Xg0/out 0.02112f
C821 Xcla0/Xc3_b/b Xcla0/Xc4_b/c 0.23507f
C822 Xcla1/Xpor2_b/a_15_60# Xcla1/Xpor2/in 0
C823 Xcla1/Xs3/a c8 0.00708f
C824 Xcla0/Xpor1/in a1 0.00557f
C825 a5 Xcla1/Xc4_b/c 0.00786f
C826 s4 Xcla1/c0 0.1364f
C827 Xcla1/Xp3/a_14_12# Xcla1/Xs3/a 0.0678f
C828 Xcla0/Xs1/b s1 0.1364f
C829 Xcla1/Xc4_b/e b6 0.00772f
C830 Xcla1/Xs1/a_14_12# s5 0.0678f
C831 Xcla0/Xg23/in gnd 0.02358f
C832 Xcla0/Xg2/out Xcla0/Xc3/in 0.16389f
C833 a4 Xcla1/Xs1/b 0.00876f
C834 Xcla0/Xg2/in vdd 0.07209f
C835 Xcla0/Xs2/a_14_12# Xcla0/Xs2/b 0.17765f
C836 Xcla1/Xc4_b/b vdd 0.12417f
C837 Xcla0/Xc4_b/e Xcla0/Xc4_b/b 0.01061f
C838 Xcla1/Xp23_b/a Xcla1/Xg3/out 0.11682f
C839 Xcla0/Xc4_b/a_8_60# vdd 0.01627f
C840 Xcla1/Xs0/a_14_12# vdd 0.02732f
C841 Xld_s1/out s1 0.03872f
C842 Xcla1/Xc3_b/a_15_12# gnd 0
C843 gnd Xld_s6/out 0.02092f
C844 Xcla0/Xp1/a_14_12# b1 0.17765f
C845 s7 vdd 0.05744f
C846 cin0 Xcla0/Xc4_b/b 0.01086f
C847 b3 a3 3.17628f
C848 c4_low gnd 0.07113f
C849 Xcla1/Xp23_b/a Xcla1/Xg23/in 0.03056f
C850 Xcla1/Xs3/a Xcla1/Xs3/b 0.14219f
C851 Xcla0/Xg3/in Xcla0/Xg3/out 0.03872f
C852 Xld_c8/out 0 0.16889f 
C853 Xcla1/Xc4_b/e 0 2.0417f 
C854 Xcla1/Xp01/in 0 0.49436f 
C855 Xcla1/Xg01_b/a_8_60# 0 0.04267f 
C856 Xcla1/Xg1/out 0 1.87699f 
C857 Xcla1/Xc4_b/b 0 1.08494f 
C858 Xcla1/Xp23/in 0 0.53423f 
C859 Xcla1/Xc3_b/a_8_12# 0 0.07884f 
C860 Xcla1/Xc3/in 0 1.40312f 
C861 Xcla1/Xc3_b/a_35_60# 0 0.03976f 
C862 Xcla1/Xc3_b/a_8_60# 0 0.05237f 
C863 b4 0 3.78706f 
C864 a4 0 2.93214f 
C865 Xcla1/Xpor3/in 0 0.57002f 
C866 Xcla1/Xg01/in 0 0.61914f 
C867 Xcla1/Xc3_b/b 0 2.4488f 
C868 Xcla1/Xpor2/in 0 0.56412f 
C869 b6 0 4.33314f 
C870 Xcla1/Xc4_b/a 0 1.06432f 
C871 Xcla1/Xg23/in 0 0.6541f 
C872 Xcla1/Xpor1/in 0 0.57002f 
C873 a6 0 3.69638f 
C874 Xcla1/Xc1_b/b 0 2.21038f 
C875 Xcla1/Xpor0/in 0 0.56412f 
C876 Xcla1/Xp23_b/a 0 3.57758f 
C877 Xcla1/Xs3/b 0 2.6833f 
C878 c8 0 2.01262f 
C879 Xcla1/Xs2/b 0 2.48161f 
C880 Xcla1/Xs1/b 0 2.25719f 
C881 Xcla1/Xg3/in 0 0.52622f 
C882 Xcla1/Xg2/out 0 3.28425f 
C883 Xcla1/Xg2/in 0 0.48634f 
C884 Xcla1/Xg0/out 0 2.21752f 
C885 Xcla1/Xg0/in 0 0.48634f 
C886 Xcla1/Xg23_b/a_8_60# 0 0.04267f 
C887 Xcla1/Xg3/out 0 2.37684f 
C888 Xcla1/Xc2/in 0 0.61914f 
C889 Xcla1/Xc2_b/a_8_60# 0 0.04267f 
C890 Xcla1/Xc4_b/c 0 2.83884f 
C891 Xcla1/Xs3/a 0 1.33202f 
C892 Xcla1/Xp3/a_14_12# 0 0.4192f 
C893 a7 0 2.71009f 
C894 b5 0 3.50266f 
C895 a5 0 2.44483f 
C896 Xcla1/Xg1/in 0 0.52622f 
C897 Xcla1/Xs2/a 0 1.31899f 
C898 Xcla1/Xp2/a_14_12# 0 0.4192f 
C899 Xcla1/Xc4_b/a_8_12# 0 0.07884f 
C900 Xcla1/Xc4/in 0 1.35874f 
C901 Xcla1/Xc4_b/a_35_60# 0 0.03976f 
C902 Xcla1/Xc4_b/a_8_60# 0 0.05237f 
C903 Xcla1/Xs1/a 0 1.33202f 
C904 Xcla1/Xp1/a_14_12# 0 0.4192f 
C905 Xcla1/Xs0/a 0 1.31899f 
C906 Xcla1/Xp0/a_14_12# 0 0.4192f 
C907 s6 0 1.64491f 
C908 Xcla1/Xs2/a_14_12# 0 0.4192f 
C909 s7 0 1.97956f 
C910 Xcla1/Xs3/a_14_12# 0 0.4192f 
C911 s5 0 1.97691f 
C912 Xcla1/Xs1/a_14_12# 0 0.4192f 
C913 b7 0 4.31559f 
C914 s4 0 1.64757f 
C915 Xcla1/Xs0/a_14_12# 0 0.4192f 
C916 Xcla1/Xp01_b/a 0 2.64737f 
C917 Xcla1/Xc1/in 0 0.6502f 
C918 Xcla1/Xc1_b/a_8_60# 0 0.04267f 
C919 Xcla1/c0 0 6.00495f 
C920 Xcla0/Xc4_b/e 0 2.0417f 
C921 Xcla0/Xp01/in 0 0.49436f 
C922 Xcla0/Xg01_b/a_8_60# 0 0.04267f 
C923 Xcla0/Xg1/out 0 1.87699f 
C924 Xcla0/Xc4_b/b 0 1.08494f 
C925 Xcla0/Xp23/in 0 0.53423f 
C926 Xcla0/Xc3_b/a_8_12# 0 0.07884f 
C927 Xcla0/Xc3/in 0 1.40312f 
C928 Xcla0/Xc3_b/a_35_60# 0 0.03976f 
C929 Xcla0/Xc3_b/a_8_60# 0 0.05237f 
C930 b0 0 3.78706f 
C931 a0 0 3.04439f 
C932 Xcla0/Xpor3/in 0 0.57002f 
C933 Xcla0/Xg01/in 0 0.61914f 
C934 Xcla0/Xc3_b/b 0 2.4488f 
C935 Xcla0/Xpor2/in 0 0.56412f 
C936 b2 0 4.33314f 
C937 Xcla0/Xc4_b/a 0 1.06432f 
C938 Xcla0/Xg23/in 0 0.6541f 
C939 Xcla0/Xpor1/in 0 0.57002f 
C940 a2 0 3.69638f 
C941 gnd 0 71.33286f 
C942 Xcla0/Xc1_b/b 0 2.21038f 
C943 Xcla0/Xpor0/in 0 0.56412f 
C944 vdd 0 0.33447p 
C945 Xcla0/Xp23_b/a 0 3.57758f 
C946 Xcla0/Xs3/b 0 2.6833f 
C947 c4_low 0 3.26562f 
C948 Xcla0/Xs2/b 0 2.48161f 
C949 Xcla0/Xs1/b 0 2.25719f 
C950 Xcla0/Xg3/in 0 0.52622f 
C951 Xcla0/Xg2/out 0 3.28425f 
C952 Xcla0/Xg2/in 0 0.48634f 
C953 Xcla0/Xg0/out 0 2.21752f 
C954 Xcla0/Xg0/in 0 0.48634f 
C955 Xcla0/Xg23_b/a_8_60# 0 0.04267f 
C956 Xcla0/Xg3/out 0 2.37684f 
C957 Xcla0/Xc2/in 0 0.61914f 
C958 Xcla0/Xc2_b/a_8_60# 0 0.04267f 
C959 Xcla0/Xc4_b/c 0 2.83884f 
C960 Xcla0/Xs3/a 0 1.33202f 
C961 Xcla0/Xp3/a_14_12# 0 0.4192f 
C962 a3 0 2.71009f 
C963 b1 0 3.50266f 
C964 a1 0 2.44483f 
C965 Xcla0/Xg1/in 0 0.52622f 
C966 Xcla0/Xs2/a 0 1.31899f 
C967 Xcla0/Xp2/a_14_12# 0 0.4192f 
C968 Xcla0/Xc4_b/a_8_12# 0 0.07884f 
C969 Xcla0/Xc4/in 0 1.35874f 
C970 Xcla0/Xc4_b/a_35_60# 0 0.03976f 
C971 Xcla0/Xc4_b/a_8_60# 0 0.05237f 
C972 Xcla0/Xs1/a 0 1.33202f 
C973 Xcla0/Xp1/a_14_12# 0 0.4192f 
C974 Xcla0/Xs0/a 0 1.31899f 
C975 Xcla0/Xp0/a_14_12# 0 0.4192f 
C976 s2 0 1.64491f 
C977 Xcla0/Xs2/a_14_12# 0 0.4192f 
C978 s3 0 1.97956f 
C979 Xcla0/Xs3/a_14_12# 0 0.4192f 
C980 s1 0 1.97691f 
C981 Xcla0/Xs1/a_14_12# 0 0.4192f 
C982 b3 0 4.31559f 
C983 s0 0 1.65023f 
C984 Xcla0/Xs0/a_14_12# 0 0.4192f 
C985 Xcla0/Xp01_b/a 0 2.64737f 
C986 Xcla0/Xc1/in 0 0.6502f 
C987 Xcla0/Xc1_b/a_8_60# 0 0.04267f 
C988 cin0 0 6.03564f 
C989 Xgating/a_23_60# 0 0.40285f 
C990 Xgating/a_8_12# 0 0.27841f 
C991 simd_mode 0 0.40254f 
C992 Xld_s7/out 0 0.16889f 
C993 Xld_s6/out 0 0.16889f 
C994 Xld_s4/out 0 0.16889f 
C995 Xld_s5/out 0 0.16889f 
C996 Xld_s3/out 0 0.16889f 
C997 Xld_s2/out 0 0.16889f 
C998 Xld_s1/out 0 0.16889f 
C999 Xld_s0/out 0 0.16889f 
.ends cla_8bit_simd
