* SPICE3 file created from cla_8bit_baseline.ext - technology: scmos

.option scale=90n
.subckt cla_8bit_baseline s0 s1 s2 s3 s4 s5 s6 s7 c8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 vdd gnd

M1000 Xld_s0/out s0 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=100p ps=50u
M1001 Xld_s0/out s0 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=50p ps=30u
M1002 Xld_s1/out s1 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=16.94n ps=7.45m
M1003 Xld_s1/out s1 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=8.23n ps=4.262m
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
M1016 Xcla0/Xc1/in Xcla0/Xg0/out Xcla0/Xc1_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.12n ps=46u
M1017 vdd cin0 Xcla0/Xc1_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.12n pd=46u as=0.2n ps=90u
M1018 Xcla0/Xc1/in Xcla0/Xg0/out gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=55p ps=26u
M1019 Xcla0/Xc1_b/a_15_12# cin0 Xcla0/Xc1/in Gnd CMOSN w=20 l=2
+  ad=60p pd=26u as=100p ps=50u
M1020 Xcla0/Xc1_b/a_8_60# Xcla0/Xc1_b/b vdd vdd CMOSP w=40 l=2
+  ad=0.12n pd=46u as=0.12n ps=46u
M1021 gnd Xcla0/Xc1_b/b Xcla0/Xc1_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=55p pd=26u as=60p ps=26u
M1022 Xcla0/Xp01/in Xcla0/Xp01_b/a vdd vdd CMOSP w=20 l=2
+  ad=60p pd=26u as=100p ps=50u
M1023 Xcla0/Xp01_b/a_15_12# Xcla0/Xp01_b/a Xcla0/Xp01/in Gnd CMOSN w=20 l=2
+  ad=60p pd=26u as=100p ps=50u
M1024 vdd Xcla0/Xc1_b/b Xcla0/Xp01/in vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=60p ps=26u
M1025 gnd Xcla0/Xc1_b/b Xcla0/Xp01_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=60p ps=26u
M1026 Xcla0/Xs0/a cin0 s0 vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0.12n ps=38u
M1027 Xcla0/Xs0/a_14_12# Xcla0/Xs0/a gnd Gnd CMOSN w=20 l=2
+  ad=0.14n pd=54u as=100p ps=50u
M1028 Xcla0/Xs0/a_14_12# Xcla0/Xs0/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0.2n ps=90u
M1029 s0 Xcla0/Xs0/a_14_12# cin0 Gnd CMOSN w=10 l=2
+  ad=40p pd=18u as=60p ps=32u
M1030 s0 Xcla0/Xs0/a cin0 vdd CMOSP w=30 l=2
+  ad=0.12n pd=38u as=0.18n ps=72u
M1031 Xcla0/Xs0/a_14_12# cin0 s0 Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=40p ps=18u
M1032 Xcla0/Xg3/in a3 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1033 Xcla0/Xg3_b/a_15_12# a3 Xcla0/Xg3/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1034 vdd b3 Xcla0/Xg3/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1035 gnd b3 Xcla0/Xg3_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1036 Xcla0/Xpor3_b/a_15_60# a3 vdd vdd CMOSP w=40 l=2
+  ad=0.12n pd=46u as=0.2n ps=90u
M1037 Xcla0/Xpor3/in a3 gnd Gnd CMOSN w=10 l=2
+  ad=30p pd=16u as=50p ps=30u
M1038 Xcla0/Xpor3/in b3 Xcla0/Xpor3_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.12n ps=46u
M1039 gnd b3 Xcla0/Xpor3/in Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=30p ps=16u
M1040 Xcla0/Xs1/a Xcla0/Xs1/b s1 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1041 Xcla0/Xs1/a_14_12# Xcla0/Xs1/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1042 Xcla0/Xs1/a_14_12# Xcla0/Xs1/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1043 s1 Xcla0/Xs1/a_14_12# Xcla0/Xs1/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.11n ps=62u
M1044 s1 Xcla0/Xs1/a Xcla0/Xs1/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.28n ps=0.122m
M1045 Xcla0/Xs1/a_14_12# Xcla0/Xs1/b s1 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1046 Xcla0/Xs3/a Xcla0/Xs3/b s3 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1047 Xcla0/Xs3/a_14_12# Xcla0/Xs3/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1048 Xcla0/Xs3/a_14_12# Xcla0/Xs3/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1049 s3 Xcla0/Xs3/a_14_12# Xcla0/Xs3/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.18n ps=90u
M1050 s3 Xcla0/Xs3/a Xcla0/Xs3/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.33n ps=0.142m
M1051 Xcla0/Xs3/a_14_12# Xcla0/Xs3/b s3 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1052 Xcla0/Xs2/a Xcla0/Xs2/b s2 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1053 Xcla0/Xs2/a_14_12# Xcla0/Xs2/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1054 Xcla0/Xs2/a_14_12# Xcla0/Xs2/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1055 s2 Xcla0/Xs2/a_14_12# Xcla0/Xs2/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.16n ps=82u
M1056 s2 Xcla0/Xs2/a Xcla0/Xs2/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.38n ps=0.162m
M1057 Xcla0/Xs2/a_14_12# Xcla0/Xs2/b s2 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1058 a0 b0 Xcla0/Xs0/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0.42n ps=0.148m
M1059 Xcla0/Xp0/a_14_12# a0 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1060 Xcla0/Xp0/a_14_12# a0 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1061 Xcla0/Xs0/a Xcla0/Xp0/a_14_12# b0 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1062 Xcla0/Xs0/a a0 b0 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1063 Xcla0/Xp0/a_14_12# b0 Xcla0/Xs0/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1064 a1 b1 Xcla0/Xs1/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1065 Xcla0/Xp1/a_14_12# a1 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1066 Xcla0/Xp1/a_14_12# a1 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1067 Xcla0/Xs1/a Xcla0/Xp1/a_14_12# b1 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1068 Xcla0/Xs1/a a1 b1 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1069 Xcla0/Xp1/a_14_12# b1 Xcla0/Xs1/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1070 vdd cin0 Xcla0/Xc4_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0.24n pd=68u as=0.3n ps=0.13m
M1071 Xcla0/Xc4_b/a_8_60# Xcla0/Xc4_b/e vdd vdd CMOSP w=60 l=2
+  ad=0.24n pd=68u as=0.24n ps=68u
M1072 Xcla0/Xc4_b/a_15_12# cin0 Xcla0/Xc4_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0.12n pd=38u as=0.15n ps=70u
M1073 Xcla0/Xc4_b/a_35_60# Xcla0/Xc4_b/c Xcla0/Xc4_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0.18n pd=68u as=0.24n ps=68u
M1074 gnd Xcla0/Xc4_b/e Xcla0/Xc4_b/a_15_12# Gnd CMOSN w=30 l=2
+  ad=90p pd=38u as=0.12n ps=38u
M1075 Xcla0/Xc4/in Xcla0/Xc4_b/a Xcla0/Xc4_b/a_35_60# vdd CMOSP w=60 l=2
+  ad=0.3n pd=0.13m as=0.3n ps=0.13m
M1076 vdd Xcla0/Xc4_b/b Xcla0/Xc4_b/a_35_60# vdd CMOSP w=30 l=2
+  ad=0.15n pd=70u as=0.18n ps=68u
M1077 Xcla0/Xc4_b/a_8_12# Xcla0/Xc4_b/c gnd Gnd CMOSN w=15 l=2
+  ad=90p pd=38u as=90p ps=38u
M1078 gnd Xcla0/Xc4_b/a Xcla0/Xc4/in Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0.11n ps=44u
M1079 Xcla0/Xc4/in Xcla0/Xc4_b/b Xcla0/Xc4_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0.11n pd=44u as=90p ps=38u
M1080 a2 b2 Xcla0/Xs2/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1081 Xcla0/Xp2/a_14_12# a2 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1082 Xcla0/Xp2/a_14_12# a2 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1083 Xcla0/Xs2/a Xcla0/Xp2/a_14_12# b2 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1084 Xcla0/Xs2/a a2 b2 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1085 Xcla0/Xp2/a_14_12# b2 Xcla0/Xs2/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1086 Xcla0/Xg1/in a1 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1087 Xcla0/Xg1_b/a_15_12# a1 Xcla0/Xg1/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1088 vdd b1 Xcla0/Xg1/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1089 gnd b1 Xcla0/Xg1_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1090 Xcla0/Xpor1_b/a_15_60# a1 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1091 Xcla0/Xpor1/in a1 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1092 Xcla0/Xpor1/in b1 Xcla0/Xpor1_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1093 gnd b1 Xcla0/Xpor1/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1094 a3 b3 Xcla0/Xs3/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1095 Xcla0/Xp3/a_14_12# a3 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1096 Xcla0/Xp3/a_14_12# a3 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1097 Xcla0/Xs3/a Xcla0/Xp3/a_14_12# b3 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1098 Xcla0/Xs3/a a3 b3 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1099 Xcla0/Xp3/a_14_12# b3 Xcla0/Xs3/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1100 Xcla0/Xc2/in Xcla0/Xc4_b/c Xcla0/Xc2_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1101 vdd cin0 Xcla0/Xc2_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1102 Xcla0/Xc2/in Xcla0/Xc4_b/c gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1103 Xcla0/Xc2_b/a_15_12# cin0 Xcla0/Xc2/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1104 Xcla0/Xc2_b/a_8_60# Xcla0/Xc4_b/e vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1105 gnd Xcla0/Xc4_b/e Xcla0/Xc2_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1106 Xcla0/Xg23/in Xcla0/Xg3/out Xcla0/Xg23_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1107 vdd Xcla0/Xp23_b/a Xcla0/Xg23_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1108 Xcla0/Xg23/in Xcla0/Xg3/out gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1109 Xcla0/Xg23_b/a_15_12# Xcla0/Xp23_b/a Xcla0/Xg23/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1110 Xcla0/Xg23_b/a_8_60# Xcla0/Xg2/out vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1111 gnd Xcla0/Xg2/out Xcla0/Xg23_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1112 Xcla0/Xg0/out Xcla0/Xg0/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.2n ps=90u
M1113 Xcla0/Xg0/out Xcla0/Xg0/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=100p ps=50u
M1114 Xcla0/Xg1/out Xcla0/Xg1/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1115 Xcla0/Xg1/out Xcla0/Xg1/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1116 Xcla0/Xg2/out Xcla0/Xg2/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1117 Xcla0/Xg2/out Xcla0/Xg2/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1118 Xcla0/Xg3/out Xcla0/Xg3/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1119 Xcla0/Xg3/out Xcla0/Xg3/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1120 Xcla0/Xs1/b Xcla0/Xc1/in vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1121 Xcla0/Xs1/b Xcla0/Xc1/in gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1122 Xcla0/Xs2/b Xcla0/Xc2/in vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1123 Xcla0/Xs2/b Xcla0/Xc2/in gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1124 Xcla1/c0 Xcla0/Xc4/in vdd vdd CMOSP w=30 l=2
+  ad=0.15n pd=70u as=0.15n ps=70u
M1125 Xcla1/c0 Xcla0/Xc4/in gnd Gnd CMOSN w=24 l=2
+  ad=0.12n pd=58u as=0.12n ps=58u
M1126 Xcla0/Xs3/b Xcla0/Xc3/in vdd vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1127 Xcla0/Xs3/b Xcla0/Xc3/in gnd Gnd CMOSN w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1128 Xcla0/Xp23/in Xcla0/Xp23_b/a vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1129 Xcla0/Xp23_b/a_15_12# Xcla0/Xp23_b/a Xcla0/Xp23/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1130 vdd Xcla0/Xc3_b/b Xcla0/Xp23/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1131 gnd Xcla0/Xc3_b/b Xcla0/Xp23_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1132 Xcla0/Xc1_b/b Xcla0/Xpor0/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1133 Xcla0/Xc1_b/b Xcla0/Xpor0/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1134 Xcla0/Xpor2_b/a_15_60# a2 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1135 Xcla0/Xpor2/in a2 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1136 Xcla0/Xpor2/in b2 Xcla0/Xpor2_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1137 gnd b2 Xcla0/Xpor2/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1138 Xcla0/Xp01_b/a Xcla0/Xpor1/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1139 Xcla0/Xp01_b/a Xcla0/Xpor1/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1140 Xcla0/Xc4_b/a Xcla0/Xg23/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1141 Xcla0/Xc4_b/a Xcla0/Xg23/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1142 Xcla0/Xg2/in a2 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1143 Xcla0/Xg2_b/a_15_12# a2 Xcla0/Xg2/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1144 vdd b2 Xcla0/Xg2/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1145 gnd b2 Xcla0/Xg2_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1146 Xcla0/Xc3_b/b Xcla0/Xpor2/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1147 Xcla0/Xc3_b/b Xcla0/Xpor2/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1148 Xcla0/Xc4_b/c Xcla0/Xg01/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1149 Xcla0/Xc4_b/c Xcla0/Xg01/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1150 Xcla0/Xp23_b/a Xcla0/Xpor3/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1151 Xcla0/Xp23_b/a Xcla0/Xpor3/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1152 Xcla0/Xg0/in a0 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1153 Xcla0/Xg0_b/a_15_12# a0 Xcla0/Xg0/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1154 vdd b0 Xcla0/Xg0/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1155 gnd b0 Xcla0/Xg0_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1156 Xcla0/Xpor0_b/a_15_60# a0 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1157 Xcla0/Xpor0/in a0 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1158 Xcla0/Xpor0/in b0 Xcla0/Xpor0_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1159 gnd b0 Xcla0/Xpor0/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1160 vdd cin0 Xcla0/Xc3_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0.78n ps=0.266m
M1161 Xcla0/Xc3_b/a_8_60# Xcla0/Xc4_b/e vdd vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0 ps=0
M1162 Xcla0/Xc3_b/a_15_12# cin0 Xcla0/Xc3_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0.24n pd=76u as=0.33n ps=0.146m
M1163 Xcla0/Xc3_b/a_35_60# Xcla0/Xc4_b/c Xcla0/Xc3_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0.66n pd=0.266m as=0 ps=0
M1164 gnd Xcla0/Xc4_b/e Xcla0/Xc3_b/a_15_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1165 Xcla0/Xc3/in Xcla0/Xg2/out Xcla0/Xc3_b/a_35_60# vdd CMOSP w=60 l=2
+  ad=0.3n pd=0.13m as=0 ps=0
M1166 vdd Xcla0/Xc3_b/b Xcla0/Xc3_b/a_35_60# vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1167 Xcla0/Xc3_b/a_8_12# Xcla0/Xc4_b/c gnd Gnd CMOSN w=15 l=2
+  ad=0 pd=0 as=0 ps=0
M1168 gnd Xcla0/Xg2/out Xcla0/Xc3/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0.22n ps=88u
M1169 Xcla0/Xc3/in Xcla0/Xc3_b/b Xcla0/Xc3_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1170 Xcla0/Xc4_b/b Xcla0/Xp23/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1171 Xcla0/Xc4_b/b Xcla0/Xp23/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1172 Xcla0/Xg01/in Xcla0/Xg1/out Xcla0/Xg01_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1173 vdd Xcla0/Xp01_b/a Xcla0/Xg01_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1174 Xcla0/Xg01/in Xcla0/Xg1/out gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1175 Xcla0/Xg01_b/a_15_12# Xcla0/Xp01_b/a Xcla0/Xg01/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1176 Xcla0/Xg01_b/a_8_60# Xcla0/Xg0/out vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1177 gnd Xcla0/Xg0/out Xcla0/Xg01_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1178 Xcla0/Xc4_b/e Xcla0/Xp01/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1179 Xcla0/Xc4_b/e Xcla0/Xp01/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1180 Xcla1/Xc1/in Xcla1/Xg0/out Xcla1/Xc1_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1181 vdd Xcla1/c0 Xcla1/Xc1_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1182 Xcla1/Xc1/in Xcla1/Xg0/out gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1183 Xcla1/Xc1_b/a_15_12# Xcla1/c0 Xcla1/Xc1/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1184 Xcla1/Xc1_b/a_8_60# Xcla1/Xc1_b/b vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1185 gnd Xcla1/Xc1_b/b Xcla1/Xc1_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1186 Xcla1/Xp01/in Xcla1/Xp01_b/a vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1187 Xcla1/Xp01_b/a_15_12# Xcla1/Xp01_b/a Xcla1/Xp01/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1188 vdd Xcla1/Xc1_b/b Xcla1/Xp01/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1189 gnd Xcla1/Xc1_b/b Xcla1/Xp01_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1190 Xcla1/Xs0/a Xcla1/c0 s4 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1191 Xcla1/Xs0/a_14_12# Xcla1/Xs0/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1192 Xcla1/Xs0/a_14_12# Xcla1/Xs0/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1193 s4 Xcla1/Xs0/a_14_12# Xcla1/c0 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.18n ps=90u
M1194 s4 Xcla1/Xs0/a Xcla1/c0 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.33n ps=0.142m
M1195 Xcla1/Xs0/a_14_12# Xcla1/c0 s4 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1196 Xcla1/Xg3/in a7 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1197 Xcla1/Xg3_b/a_15_12# a7 Xcla1/Xg3/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1198 vdd b7 Xcla1/Xg3/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1199 gnd b7 Xcla1/Xg3_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1200 Xcla1/Xpor3_b/a_15_60# a7 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1201 Xcla1/Xpor3/in a7 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1202 Xcla1/Xpor3/in b7 Xcla1/Xpor3_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1203 gnd b7 Xcla1/Xpor3/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1204 Xcla1/Xs1/a Xcla1/Xs1/b s5 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1205 Xcla1/Xs1/a_14_12# Xcla1/Xs1/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1206 Xcla1/Xs1/a_14_12# Xcla1/Xs1/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1207 s5 Xcla1/Xs1/a_14_12# Xcla1/Xs1/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.11n ps=62u
M1208 s5 Xcla1/Xs1/a Xcla1/Xs1/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.28n ps=0.122m
M1209 Xcla1/Xs1/a_14_12# Xcla1/Xs1/b s5 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1210 Xcla1/Xs3/a Xcla1/Xs3/b s7 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1211 Xcla1/Xs3/a_14_12# Xcla1/Xs3/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1212 Xcla1/Xs3/a_14_12# Xcla1/Xs3/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1213 s7 Xcla1/Xs3/a_14_12# Xcla1/Xs3/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.18n ps=90u
M1214 s7 Xcla1/Xs3/a Xcla1/Xs3/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.33n ps=0.142m
M1215 Xcla1/Xs3/a_14_12# Xcla1/Xs3/b s7 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1216 Xcla1/Xs2/a Xcla1/Xs2/b s6 vdd CMOSP w=30 l=2
+  ad=0.42n pd=0.148m as=0.24n ps=76u
M1217 Xcla1/Xs2/a_14_12# Xcla1/Xs2/a gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1218 Xcla1/Xs2/a_14_12# Xcla1/Xs2/a vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1219 s6 Xcla1/Xs2/a_14_12# Xcla1/Xs2/b Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=0.16n ps=82u
M1220 s6 Xcla1/Xs2/a Xcla1/Xs2/b vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.38n ps=0.162m
M1221 Xcla1/Xs2/a_14_12# Xcla1/Xs2/b s6 Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1222 a4 b4 Xcla1/Xs0/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1223 Xcla1/Xp0/a_14_12# a4 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1224 Xcla1/Xp0/a_14_12# a4 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1225 Xcla1/Xs0/a Xcla1/Xp0/a_14_12# b4 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1226 Xcla1/Xs0/a a4 b4 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1227 Xcla1/Xp0/a_14_12# b4 Xcla1/Xs0/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1228 a5 b5 Xcla1/Xs1/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1229 Xcla1/Xp1/a_14_12# a5 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1230 Xcla1/Xp1/a_14_12# a5 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1231 Xcla1/Xs1/a Xcla1/Xp1/a_14_12# b5 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1232 Xcla1/Xs1/a a5 b5 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1233 Xcla1/Xp1/a_14_12# b5 Xcla1/Xs1/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1234 vdd Xcla1/c0 Xcla1/Xc4_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0.78n ps=0.266m
M1235 Xcla1/Xc4_b/a_8_60# Xcla1/Xc4_b/e vdd vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0 ps=0
M1236 Xcla1/Xc4_b/a_15_12# Xcla1/c0 Xcla1/Xc4_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0.24n pd=76u as=0.33n ps=0.146m
M1237 Xcla1/Xc4_b/a_35_60# Xcla1/Xc4_b/c Xcla1/Xc4_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0.66n pd=0.266m as=0 ps=0
M1238 gnd Xcla1/Xc4_b/e Xcla1/Xc4_b/a_15_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1239 Xcla1/Xc4/in Xcla1/Xc4_b/a Xcla1/Xc4_b/a_35_60# vdd CMOSP w=60 l=2
+  ad=0.3n pd=0.13m as=0 ps=0
M1240 vdd Xcla1/Xc4_b/b Xcla1/Xc4_b/a_35_60# vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1241 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4_b/c gnd Gnd CMOSN w=15 l=2
+  ad=0 pd=0 as=0 ps=0
M1242 gnd Xcla1/Xc4_b/a Xcla1/Xc4/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0.22n ps=88u
M1243 Xcla1/Xc4/in Xcla1/Xc4_b/b Xcla1/Xc4_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1244 a6 b6 Xcla1/Xs2/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1245 Xcla1/Xp2/a_14_12# a6 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1246 Xcla1/Xp2/a_14_12# a6 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1247 Xcla1/Xs2/a Xcla1/Xp2/a_14_12# b6 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1248 Xcla1/Xs2/a a6 b6 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1249 Xcla1/Xp2/a_14_12# b6 Xcla1/Xs2/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1250 Xcla1/Xg1/in a5 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1251 Xcla1/Xg1_b/a_15_12# a5 Xcla1/Xg1/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1252 vdd b5 Xcla1/Xg1/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1253 gnd b5 Xcla1/Xg1_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1254 Xcla1/Xpor1_b/a_15_60# a5 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1255 Xcla1/Xpor1/in a5 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1256 Xcla1/Xpor1/in b5 Xcla1/Xpor1_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1257 gnd b5 Xcla1/Xpor1/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1258 a7 b7 Xcla1/Xs3/a vdd CMOSP w=30 l=2
+  ad=0.18n pd=72u as=0 ps=0
M1259 Xcla1/Xp3/a_14_12# a7 gnd Gnd CMOSN w=20 l=2
+  ad=0.2n pd=86u as=0 ps=0
M1260 Xcla1/Xp3/a_14_12# a7 vdd vdd CMOSP w=40 l=2
+  ad=0.28n pd=94u as=0 ps=0
M1261 Xcla1/Xs3/a Xcla1/Xp3/a_14_12# b7 Gnd CMOSN w=10 l=2
+  ad=80p pd=36u as=60p ps=32u
M1262 Xcla1/Xs3/a a7 b7 vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0.18n ps=72u
M1263 Xcla1/Xp3/a_14_12# b7 Xcla1/Xs3/a Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1264 Xcla1/Xc2/in Xcla1/Xc4_b/c Xcla1/Xc2_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1265 vdd Xcla1/c0 Xcla1/Xc2_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1266 Xcla1/Xc2/in Xcla1/Xc4_b/c gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1267 Xcla1/Xc2_b/a_15_12# Xcla1/c0 Xcla1/Xc2/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1268 Xcla1/Xc2_b/a_8_60# Xcla1/Xc4_b/e vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1269 gnd Xcla1/Xc4_b/e Xcla1/Xc2_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1270 Xcla1/Xg23/in Xcla1/Xg3/out Xcla1/Xg23_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1271 vdd Xcla1/Xp23_b/a Xcla1/Xg23_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1272 Xcla1/Xg23/in Xcla1/Xg3/out gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1273 Xcla1/Xg23_b/a_15_12# Xcla1/Xp23_b/a Xcla1/Xg23/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1274 Xcla1/Xg23_b/a_8_60# Xcla1/Xg2/out vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1275 gnd Xcla1/Xg2/out Xcla1/Xg23_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1276 Xcla1/Xg0/out Xcla1/Xg0/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1277 Xcla1/Xg0/out Xcla1/Xg0/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1278 Xcla1/Xg1/out Xcla1/Xg1/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1279 Xcla1/Xg1/out Xcla1/Xg1/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1280 Xcla1/Xg2/out Xcla1/Xg2/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1281 Xcla1/Xg2/out Xcla1/Xg2/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1282 Xcla1/Xg3/out Xcla1/Xg3/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1283 Xcla1/Xg3/out Xcla1/Xg3/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1284 Xcla1/Xs1/b Xcla1/Xc1/in vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1285 Xcla1/Xs1/b Xcla1/Xc1/in gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1286 Xcla1/Xs2/b Xcla1/Xc2/in vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1287 Xcla1/Xs2/b Xcla1/Xc2/in gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1288 c8 Xcla1/Xc4/in vdd vdd CMOSP w=30 l=2
+  ad=0.15n pd=70u as=0 ps=0
M1289 c8 Xcla1/Xc4/in gnd Gnd CMOSN w=24 l=2
+  ad=0.12n pd=58u as=0 ps=0
M1290 Xcla1/Xs3/b Xcla1/Xc3/in vdd vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1291 Xcla1/Xs3/b Xcla1/Xc3/in gnd Gnd CMOSN w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1292 Xcla1/Xp23/in Xcla1/Xp23_b/a vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1293 Xcla1/Xp23_b/a_15_12# Xcla1/Xp23_b/a Xcla1/Xp23/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1294 vdd Xcla1/Xc3_b/b Xcla1/Xp23/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1295 gnd Xcla1/Xc3_b/b Xcla1/Xp23_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1296 Xcla1/Xc1_b/b Xcla1/Xpor0/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1297 Xcla1/Xc1_b/b Xcla1/Xpor0/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1298 Xcla1/Xpor2_b/a_15_60# a6 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1299 Xcla1/Xpor2/in a6 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1300 Xcla1/Xpor2/in b6 Xcla1/Xpor2_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1301 gnd b6 Xcla1/Xpor2/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1302 Xcla1/Xp01_b/a Xcla1/Xpor1/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1303 Xcla1/Xp01_b/a Xcla1/Xpor1/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1304 Xcla1/Xc4_b/a Xcla1/Xg23/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1305 Xcla1/Xc4_b/a Xcla1/Xg23/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1306 Xcla1/Xg2/in a6 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1307 Xcla1/Xg2_b/a_15_12# a6 Xcla1/Xg2/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1308 vdd b6 Xcla1/Xg2/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1309 gnd b6 Xcla1/Xg2_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1310 Xcla1/Xc3_b/b Xcla1/Xpor2/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1311 Xcla1/Xc3_b/b Xcla1/Xpor2/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1312 Xcla1/Xc4_b/c Xcla1/Xg01/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1313 Xcla1/Xc4_b/c Xcla1/Xg01/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1314 Xcla1/Xp23_b/a Xcla1/Xpor3/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1315 Xcla1/Xp23_b/a Xcla1/Xpor3/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1316 Xcla1/Xg0/in a4 vdd vdd CMOSP w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1317 Xcla1/Xg0_b/a_15_12# a4 Xcla1/Xg0/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=100p ps=50u
M1318 vdd b4 Xcla1/Xg0/in vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1319 gnd b4 Xcla1/Xg0_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1320 Xcla1/Xpor0_b/a_15_60# a4 vdd vdd CMOSP w=40 l=2
+  ad=0.24n pd=92u as=0 ps=0
M1321 Xcla1/Xpor0/in a4 gnd Gnd CMOSN w=10 l=2
+  ad=60p pd=32u as=0 ps=0
M1322 Xcla1/Xpor0/in b4 Xcla1/Xpor0_b/a_15_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1323 gnd b4 Xcla1/Xpor0/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1324 vdd Xcla1/c0 Xcla1/Xc3_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0.78n ps=0.266m
M1325 Xcla1/Xc3_b/a_8_60# Xcla1/Xc4_b/e vdd vdd CMOSP w=60 l=2
+  ad=0 pd=0 as=0 ps=0
M1326 Xcla1/Xc3_b/a_15_12# Xcla1/c0 Xcla1/Xc3_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0.24n pd=76u as=0.33n ps=0.146m
M1327 Xcla1/Xc3_b/a_35_60# Xcla1/Xc4_b/c Xcla1/Xc3_b/a_8_60# vdd CMOSP w=60 l=2
+  ad=0.66n pd=0.266m as=0 ps=0
M1328 gnd Xcla1/Xc4_b/e Xcla1/Xc3_b/a_15_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1329 Xcla1/Xc3/in Xcla1/Xg2/out Xcla1/Xc3_b/a_35_60# vdd CMOSP w=60 l=2
+  ad=0.3n pd=0.13m as=0 ps=0
M1330 vdd Xcla1/Xc3_b/b Xcla1/Xc3_b/a_35_60# vdd CMOSP w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1331 Xcla1/Xc3_b/a_8_12# Xcla1/Xc4_b/c gnd Gnd CMOSN w=15 l=2
+  ad=0 pd=0 as=0 ps=0
M1332 gnd Xcla1/Xg2/out Xcla1/Xc3/in Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0.22n ps=88u
M1333 Xcla1/Xc3/in Xcla1/Xc3_b/b Xcla1/Xc3_b/a_8_12# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1334 Xcla1/Xc4_b/b Xcla1/Xp23/in vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1335 Xcla1/Xc4_b/b Xcla1/Xp23/in gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
M1336 Xcla1/Xg01/in Xcla1/Xg1/out Xcla1/Xg01_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0.44n ps=0.182m
M1337 vdd Xcla1/Xp01_b/a Xcla1/Xg01_b/a_8_60# vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1338 Xcla1/Xg01/in Xcla1/Xg1/out gnd Gnd CMOSN w=10 l=2
+  ad=0.15n pd=80u as=0 ps=0
M1339 Xcla1/Xg01_b/a_15_12# Xcla1/Xp01_b/a Xcla1/Xg01/in Gnd CMOSN w=20 l=2
+  ad=0.12n pd=52u as=0 ps=0
M1340 Xcla1/Xg01_b/a_8_60# Xcla1/Xg0/out vdd vdd CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1341 gnd Xcla1/Xg0/out Xcla1/Xg01_b/a_15_12# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1342 Xcla1/Xc4_b/e Xcla1/Xp01/in vdd vdd CMOSP w=40 l=2
+  ad=0.2n pd=90u as=0 ps=0
M1343 Xcla1/Xc4_b/e Xcla1/Xp01/in gnd Gnd CMOSN w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1344 Xld_c8/out c8 vdd vdd CMOSP w=20 l=2
+  ad=100p pd=50u as=0 ps=0
M1345 Xld_c8/out c8 gnd Gnd CMOSN w=10 l=2
+  ad=50p pd=30u as=0 ps=0
C0 Xcla1/Xg0/in gnd 0.00302f
C1 Xcla0/Xg3/in Xcla0/Xg3_b/a_15_12# 0
C2 Xcla0/Xpor1/in Xcla0/Xp01_b/a 0.03872f
C3 Xcla1/Xc2/in Xcla1/c0 0.03056f
C4 Xcla1/Xc4_b/c Xcla1/Xc4/in 0.05378f
C5 Xcla1/Xc3_b/b Xcla1/Xc3_b/a_8_12# 0.00121f
C6 gnd cin0 0.07396f
C7 a5 vdd 0.24721f
C8 Xcla0/Xg0/out Xcla0/Xg01_b/a_8_60# 0.0055f
C9 Xcla1/c0 Xcla1/Xc4_b/a 0
C10 Xcla0/Xc3_b/b Xcla0/Xp23/in 0.04083f
C11 Xcla0/Xs3/a_14_12# vdd 0.02732f
C12 b5 Xcla1/Xs2/b 0.02102f
C13 Xcla1/Xg23/in Xcla1/Xg3/out 0.02886f
C14 s1 Xld_s1/out 0.03872f
C15 Xld_c8/out gnd 0.02092f
C16 Xcla0/Xs2/b gnd 0.06209f
C17 Xcla0/Xc2/in gnd 0.02398f
C18 Xcla0/Xc3/in Xcla0/Xc4_b/c 0.0315f
C19 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4_b/a_15_12# 0.01498f
C20 Xcla0/Xc4_b/b Xcla0/Xc4_b/e 0.01061f
C21 Xcla1/c0 Xcla1/Xg0_b/a_15_12# 0.00317f
C22 a0 b0 2.88763f
C23 Xcla0/Xp23/in Xcla0/Xp23_b/a 0.06363f
C24 gnd Xcla0/Xg1/out 0.31535f
C25 Xcla0/Xg0/in Xcla0/Xg0_b/a_15_12# 0
C26 Xcla0/Xs1/b gnd 0.03378f
C27 b5 Xcla1/Xg1/in 0.0512f
C28 s5 Xcla1/Xs1/a_14_12# 0.0678f
C29 Xcla0/Xc4_b/b cin0 0.01086f
C30 Xcla1/Xc3_b/a_8_60# vdd 0.01619f
C31 Xcla0/Xs2/b Xcla0/Xp1/a_14_12# 0.01042f
C32 Xcla1/Xc3_b/a_35_60# Xcla1/Xc3/in 0.03718f
C33 Xcla1/Xc4_b/c Xcla1/Xc4_b/a_8_60# 0.00719f
C34 Xcla0/Xp23_b/a Xcla0/Xg23_b/a_8_60# 0.0055f
C35 b6 Xcla1/Xg2/out 0.01643f
C36 Xcla0/Xp23/in Xcla0/Xp23_b/a_15_12# 0
C37 Xld_s2/out vdd 0.02947f
C38 Xcla0/Xpor3/in b3 0.02942f
C39 Xcla1/Xc3_b/a_35_60# vdd 0.03723f
C40 Xcla1/Xc2_b/a_8_60# vdd 0.01319f
C41 Xcla1/Xs3/a_14_12# Xcla1/Xs3/a 0.03774f
C42 Xcla0/Xg2/out vdd 0.68322f
C43 Xcla0/Xg01/in Xcla0/Xg1/out 0.03797f
C44 b0 Xcla0/Xs0/a 0.1364f
C45 Xcla0/Xg2/in vdd 0.07209f
C46 Xcla1/Xg2/out gnd 0.02591f
C47 Xcla0/Xg3/out Xcla0/Xp23_b/a 0.11682f
C48 s6 Xcla1/Xs2/a_14_12# 0.0678f
C49 Xcla0/Xc3_b/a_35_60# Xcla0/Xc3_b/a_8_60# 0
C50 Xcla0/Xs3/a Xcla0/Xp3/a_14_12# 0.0678f
C51 Xcla0/Xc1_b/b Xcla0/Xp01_b/a 0.07239f
C52 Xcla1/Xc2/in Xcla1/Xc2_b/a_15_12# 0
C53 Xcla0/Xpor1/in Xcla0/Xpor1_b/a_15_60# 0
C54 a3 gnd 2.98806f
C55 Xcla1/Xg2/out Xcla1/Xc4_b/e 0.00801f
C56 Xcla1/Xp0/a_14_12# vdd 0.02732f
C57 Xcla1/Xpor1_b/a_15_60# vdd 0
C58 gnd Xcla1/Xs0/a_14_12# 0.03015f
C59 Xcla0/Xg0/out Xcla0/Xc1/in 0.02112f
C60 a0 Xcla0/Xpor0/in 0.00557f
C61 b0 vdd 0.29838f
C62 Xcla0/Xp01_b/a_15_12# cin0 0.00317f
C63 Xcla0/Xs1/a_14_12# vdd 0.02732f
C64 Xcla0/Xg3/in gnd 0.00243f
C65 Xcla1/Xg0/in Xcla1/Xg0/out 0.03751f
C66 vdd Xcla1/Xs1/a 0.21276f
C67 Xcla0/Xc4_b/a_8_12# Xcla0/Xc4_b/c 0.0082f
C68 Xcla1/c0 Xcla0/Xp23_b/a 0.01053f
C69 Xcla1/Xs2/b s6 0.1364f
C70 Xcla0/Xc1_b/a_8_60# Xcla0/Xc1/in 0.02117f
C71 Xcla1/Xg0/in b4 0.06173f
C72 Xcla1/Xs3/a_14_12# s7 0.0678f
C73 Xcla1/Xc2/in Xcla1/Xc2_b/a_8_60# 0.02117f
C74 Xcla0/Xpor3_b/a_15_60# vdd 0
C75 Xcla1/Xpor2/in b6 0.01824f
C76 Xcla0/Xc3/in vdd 0.03489f
C77 Xcla0/Xpor3/in vdd 0.0296f
C78 gnd Xcla1/Xc4/in 0.00333f
C79 Xcla0/Xs3/b a2 0.02561f
C80 vdd Xcla1/Xs1/b 0.17217f
C81 Xcla1/Xpor2/in gnd 0.05599f
C82 Xcla1/Xc4_b/c Xcla1/Xc3_b/a_15_12# 0.00255f
C83 Xcla1/Xs3/a_14_12# vdd 0.02732f
C84 s4 vdd 0.06488f
C85 Xcla1/Xs2/a vdd 0.21283f
C86 Xcla1/Xg01_b/a_8_60# Xcla1/Xg01/in 0.02117f
C87 Xcla1/c0 Xcla1/Xc1/in 0.03865f
C88 Xcla1/Xc4_b/a_8_12# Xcla1/c0 0.00564f
C89 Xcla1/Xc4_b/a_35_60# Xcla1/Xc4/in 0.03718f
C90 s0 cin0 0.1364f
C91 Xcla0/Xg0/out gnd 0.02591f
C92 a6 Xcla1/Xs3/b 0.02561f
C93 gnd b1 0.05215f
C94 Xcla0/Xc1_b/b Xcla0/Xc4_b/e 0.00824f
C95 Xcla1/Xpor3_b/a_15_60# Xcla1/Xpor3/in 0
C96 gnd Xcla0/Xs1/a 0.0028f
C97 Xcla1/Xs3/b c8 0.00678f
C98 vdd Xcla0/Xpor0/in 0.0296f
C99 Xcla1/Xc1_b/b Xcla1/Xc1_b/a_8_60# 0.0055f
C100 Xcla1/Xc4_b/e Xcla1/Xc4_b/a_8_60# 0.00564f
C101 Xld_s2/out s2 0.04215f
C102 Xcla1/Xp23_b/a_15_12# gnd 0
C103 Xcla0/Xc1_b/b cin0 0.07753f
C104 Xcla1/c0 a6 0.00795f
C105 Xcla0/Xg0/in cin0 0.00466f
C106 Xcla1/Xp2/a_14_12# Xcla1/Xs3/b 0
C107 Xcla1/Xc1_b/a_8_60# Xcla1/Xg0/out 0.00613f
C108 Xcla0/Xp3/a_14_12# gnd 0.01816f
C109 b1 Xcla0/Xp1/a_14_12# 0.17765f
C110 Xcla1/Xg01_b/a_8_60# Xcla1/Xg0/out 0.0055f
C111 Xcla1/Xg2/out Xcla1/Xg3/out 0.18146f
C112 Xcla0/Xg0/out Xcla0/Xg01/in 0.00744f
C113 Xcla0/Xs1/a Xcla0/Xp1/a_14_12# 0.0678f
C114 Xcla1/Xc4_b/a_35_60# Xcla1/Xc4_b/a_8_60# 0
C115 Xcla1/Xp01_b/a vdd 0.10128f
C116 Xcla0/Xc3_b/b Xcla0/Xg2/out 1.16723f
C117 Xcla1/Xp23_b/a a7 0.05201f
C118 gnd Xcla1/Xc1_b/a_15_12# 0
C119 Xcla0/Xg2/out Xcla0/Xp23_b/a 0.07268f
C120 Xcla0/Xc4/in Xcla0/Xc4_b/a_8_12# 0.05213f
C121 Xcla0/Xs1/a_14_12# s1 0.0678f
C122 Xcla1/Xs3/a a7 0.01823f
C123 Xcla0/Xc3/in Xcla0/Xc3_b/a_8_12# 0.05213f
C124 s5 Xcla1/Xs1/a 0.01823f
C125 Xcla1/Xc3_b/b Xcla1/c0 0.00795f
C126 b6 Xcla1/Xc4_b/c 0.00772f
C127 a0 Xcla0/Xs0/a 0.01823f
C128 gnd Xcla1/Xc3_b/a_15_12# 0
C129 Xcla0/Xc3_b/b Xcla0/Xc3/in 0.0638f
C130 Xcla0/Xs2/a vdd 0.21283f
C131 Xcla0/Xc4_b/c vdd 0.22164f
C132 Xcla1/Xp23_b/a vdd 0.10128f
C133 Xcla0/Xg1/in Xcla0/Xg1_b/a_15_12# 0
C134 Xcla1/Xs3/a s7 0.01823f
C135 Xcla1/Xc4_b/c gnd 0.05464f
C136 Xcla0/Xpor1/in b1 0.02942f
C137 Xld_s4/out s4 0.04215f
C138 Xcla1/Xg1/out gnd 0.31535f
C139 s5 Xcla1/Xs1/b 0.1364f
C140 Xcla0/Xg01/in Xcla0/Xg01_b/a_8_60# 0.02117f
C141 s3 vdd 0.06784f
C142 Xcla0/Xs3/a gnd 0.0028f
C143 Xcla0/Xpor3/in Xcla0/Xp23_b/a 0.03872f
C144 Xcla1/Xc4_b/e Xcla1/Xc4_b/c 0.67873f
C145 a0 vdd 2.50644f
C146 Xcla1/Xp23_b/a b7 0.52914f
C147 Xcla0/Xc4/in Xcla0/Xc4_b/c 0.05378f
C148 gnd Xcla0/Xg3_b/a_15_12# 0
C149 Xcla1/Xs3/a vdd 0.21276f
C150 Xcla0/Xg2/out a2 0.01614f
C151 Xcla1/c0 Xcla1/Xg0/in 0.00466f
C152 Xcla1/Xg0/in a4 0.06363f
C153 Xcla0/Xg2/in a2 0.06363f
C154 a7 Xcla1/Xg3/in 0.06363f
C155 b3 vdd 0.24943f
C156 Xcla1/Xc4_b/a_35_60# Xcla1/Xc4_b/c 0.00471f
C157 vdd a7 0.23912f
C158 Xcla1/Xs2/b a5 0.01079f
C159 Xcla1/Xc3_b/a_8_12# Xcla1/Xc3_b/a_15_12# 0.01498f
C160 Xcla1/Xs3/a b7 0.1364f
C161 b0 Xcla0/Xp0/a_14_12# 0.17765f
C162 Xcla1/Xc4_b/c Xcla1/Xc3_b/a_8_12# 0.02153f
C163 Xcla0/Xs2/a Xcla0/Xp2/a_14_12# 0.0678f
C164 Xcla1/Xpor0_b/a_15_60# vdd 0
C165 gnd Xcla1/Xg3_b/a_15_12# 0
C166 gnd Xcla0/Xs2/a_14_12# 0.03015f
C167 b7 a7 2.86287f
C168 Xcla1/Xg01/in Xcla1/Xc4_b/c 0.03751f
C169 Xcla0/Xs0/a vdd 0.21283f
C170 b5 Xcla1/Xc4_b/c 0.00824f
C171 Xcla0/Xc4_b/a_8_12# Xcla0/Xc4_b/a 0.01736f
C172 gnd Xcla0/Xc1/in 0.03555f
C173 Xcla1/Xg1/out Xcla1/Xg01/in 0.03797f
C174 Xcla1/Xc1/in Xcla1/Xs1/b 0.03872f
C175 a5 Xcla1/Xg1/in 0.06363f
C176 gnd b2 0.02979f
C177 Xcla1/Xg1/out b5 0.01666f
C178 s7 vdd 0.05744f
C179 Xcla1/Xc3/in vdd 0.03489f
C180 Xcla1/Xg2/in vdd 0.07209f
C181 Xcla0/Xg0/out Xcla0/Xc1_b/b 0.54527f
C182 b0 Xcla0/Xp01_b/a 0.00819f
C183 Xcla0/Xg0/out Xcla0/Xg0/in 0.03751f
C184 Xcla0/Xg23/in gnd 0.02358f
C185 Xcla0/Xc2_b/a_15_12# Xcla0/Xc2/in 0
C186 Xcla0/Xc1_b/a_8_60# Xcla0/Xc1_b/b 0.0055f
C187 vdd Xcla1/Xg3/in 0.07102f
C188 Xcla0/Xg3/out a3 0.01618f
C189 Xcla1/Xp3/a_14_12# gnd 0.01816f
C190 Xcla1/Xc3_b/b Xcla1/Xc3_b/a_35_60# 0.00567f
C191 Xcla1/Xc4_b/b vdd 0.12417f
C192 Xcla0/Xc4_b/b b2 0.00795f
C193 Xcla0/Xg3/out Xcla0/Xg3/in 0.03872f
C194 Xcla1/c0 Xcla1/Xg2/out 0.00824f
C195 Xcla1/Xg23_b/a_8_60# Xcla1/Xp23_b/a 0.0055f
C196 b6 gnd 0.02979f
C197 b7 Xcla1/Xg3/in 0.0512f
C198 Xcla1/Xpor2_b/a_15_60# vdd 0
C199 b7 vdd 0.24095f
C200 Xcla1/Xs0/a_14_12# Xcla1/Xs0/a 0.03774f
C201 Xcla0/Xc4_b/c Xcla0/Xc3_b/a_8_12# 0.02153f
C202 Xcla1/Xg1/out Xcla1/Xg0/out 0.18146f
C203 Xcla0/Xc4_b/b Xcla0/Xc4_b/a_35_60# 0.01325f
C204 a6 Xcla1/Xs2/a 0.01823f
C205 Xcla1/c0 Xcla1/Xc1_b/a_8_60# 0.0055f
C206 Xcla0/Xs2/a s2 0.01823f
C207 Xcla1/c0 a3 0.03902f
C208 Xcla0/Xc4/in vdd 0.03492f
C209 b6 Xcla1/Xc4_b/e 0.00772f
C210 Xcla1/Xs3/a_14_12# c8 0.00834f
C211 Xcla0/Xc4_b/c Xcla0/Xc4_b/a 0.15328f
C212 Xcla0/Xc4_b/a_15_12# Xcla0/Xc4_b/a_8_12# 0.01498f
C213 Xcla1/c0 Xcla1/Xs0/a_14_12# 0.17765f
C214 Xcla0/Xc3_b/b Xcla0/Xc4_b/c 0.23507f
C215 gnd Xcla1/Xp1/a_14_12# 0.01816f
C216 Xcla1/Xs2/b Xcla1/Xs1/a 0.01033f
C217 gnd Xcla0/Xg2_b/a_15_12# 0
C218 Xcla1/Xc4_b/e gnd 0.05115f
C219 Xcla0/Xg2/out Xcla0/Xc4_b/e 0.00801f
C220 Xcla1/Xc2/in vdd 0.03067f
C221 Xcla1/Xpor3/in gnd 0.04403f
C222 Xcla0/Xp01/in vdd 0.07209f
C223 Xcla1/Xs2/a Xcla1/Xp2/a_14_12# 0.0678f
C224 Xcla1/Xc4_b/a vdd 0.0493f
C225 gnd Xcla0/Xp1/a_14_12# 0.01816f
C226 Xcla1/Xs2/a Xcla1/Xs2/a_14_12# 0.03774f
C227 Xcla0/Xp2/a_14_12# vdd 0.02732f
C228 Xcla0/Xg2/out cin0 0.00824f
C229 Xcla1/Xc4_b/b Xcla1/Xc4_b/a 0.00895f
C230 Xcla0/Xc4_b/b gnd 0.03367f
C231 gnd Xcla0/Xg01/in 0.02398f
C232 b0 Xcla0/Xc4_b/e 0.00795f
C233 gnd Xcla1/Xc3_b/a_8_12# 0.04733f
C234 Xcla1/Xs2/b Xcla1/Xs2/a 0.14676f
C235 Xcla0/Xs0/a_14_12# Xcla0/Xs0/a 0.03774f
C236 Xcla1/Xg01/in gnd 0.02398f
C237 Xcla1/Xg1_b/a_15_12# Xcla1/Xg1/in 0
C238 b5 gnd 0.05215f
C239 Xcla1/Xp23/in Xcla1/Xp23_b/a 0.06363f
C240 b0 cin0 0.02022f
C241 Xcla1/Xc4_b/e Xcla1/Xc3_b/a_8_12# 0.0055f
C242 Xcla0/Xp23_b/a b3 0.52914f
C243 b5 Xcla1/Xp1/a_14_12# 0.17765f
C244 Xcla0/Xg1/in vdd 0.07102f
C245 a1 Xcla0/Xc4_b/c 0.00786f
C246 Xcla1/Xc4_b/e b5 0.00801f
C247 Xcla1/Xg23_b/a_8_60# vdd 0.01319f
C248 Xcla1/c0 Xcla1/Xc4_b/a_8_60# 0.0055f
C249 Xcla1/Xg2_b/a_15_12# gnd 0
C250 Xcla0/Xs0/a_14_12# vdd 0.02732f
C251 Xcla0/Xc4_b/c a2 0.00772f
C252 Xcla0/Xs2/a a2 0.01823f
C253 Xcla1/Xc1_b/b gnd 0.03795f
C254 s2 vdd 0.06488f
C255 Xcla0/Xs1/b b0 0.01295f
C256 s1 vdd 0.06784f
C257 vdd Xcla0/Xc4_b/a 0.0493f
C258 Xcla0/Xs1/b Xcla0/Xs1/a_14_12# 0.17765f
C259 Xcla1/Xc3_b/a_35_60# Xcla1/Xg2/out 0
C260 gnd Xcla0/Xp01_b/a_15_12# 0
C261 Xcla1/c0 Xcla0/Xp3/a_14_12# 0.00834f
C262 Xcla0/Xpor1/in gnd 0.04403f
C263 Xld_s4/out vdd 0.02947f
C264 Xcla0/Xc4_b/c Xcla0/Xc3_b/a_8_60# 0
C265 Xcla0/Xc3_b/b vdd 0.17901f
C266 a0 Xcla0/Xp0/a_14_12# 0.03774f
C267 gnd Xcla1/Xg0/out 0.02591f
C268 Xcla1/Xc1_b/b Xcla1/Xc4_b/e 0.00824f
C269 s5 vdd 0.06784f
C270 a6 Xcla1/Xp23_b/a 0.00819f
C271 Xcla1/Xg23/in Xcla1/Xp23_b/a 0.03056f
C272 b4 gnd 0.02979f
C273 Xcla1/Xc4_b/e Xcla1/Xg0/out 0.01279f
C274 Xcla1/c0 Xcla1/Xc1_b/a_15_12# 0.00317f
C275 Xcla1/Xg3/out gnd 0.0481f
C276 Xcla0/Xc4/in Xcla0/Xc4_b/a 0.20139f
C277 Xcla0/Xc1_b/b Xcla0/Xc1/in 0.00744f
C278 Xcla0/Xp23_b/a vdd 0.10128f
C279 Xld_s5/out vdd 0.02947f
C280 b4 Xcla1/Xc4_b/e 0.00795f
C281 Xcla0/Xc4_b/a_8_60# Xcla0/Xc4_b/c 0.00719f
C282 Xld_s3/out s3 0.03872f
C283 Xcla0/Xpor0/in cin0 0.00427f
C284 a0 Xcla0/Xp01_b/a 0.00819f
C285 Xcla0/Xs3/a Xcla0/Xs3/b 0.14219f
C286 Xcla0/Xc4_b/a_8_12# Xcla0/Xc4_b/e 0.0055f
C287 Xcla0/Xs0/a Xcla0/Xp0/a_14_12# 0.0678f
C288 Xcla1/Xs3/a c8 0.00708f
C289 s0 gnd 0.03794f
C290 gnd s6 0.03794f
C291 Xcla1/Xp23/in vdd 0.07102f
C292 Xcla1/Xp23/in Xcla1/Xc4_b/b 0.03872f
C293 Xcla1/Xg01/in Xcla1/Xg0/out 0.00744f
C294 Xcla0/Xc4_b/a_8_12# cin0 0.00564f
C295 a7 c8 0.03902f
C296 gnd Xcla0/Xc3_b/a_15_12# 0
C297 Xcla0/Xpor3/in a3 0.00557f
C298 Xcla1/Xc1/in vdd 0.0296f
C299 Xcla1/Xc4_b/a_15_12# gnd 0
C300 Xcla0/Xpor0_b/a_15_60# Xcla0/Xpor0/in 0
C301 Xcla1/Xc3_b/b Xcla1/Xp23_b/a 0.07239f
C302 a1 vdd 0.24721f
C303 Xcla1/c0 Xcla1/Xc4_b/c 0.03231f
C304 Xcla1/Xc4_b/b Xcla1/Xc4_b/a_8_12# 0.00121f
C305 Xcla0/Xp0/a_14_12# vdd 0.02732f
C306 Xcla0/Xc1_b/b gnd 0.03795f
C307 Xcla1/c0 Xcla0/Xs3/a 0.00708f
C308 Xcla0/Xg0/in gnd 0.00302f
C309 Xcla0/Xpor2_b/a_15_60# vdd 0
C310 a6 Xcla1/Xg2/in 0.06363f
C311 vdd a2 2.50654f
C312 Xcla1/Xs0/a_14_12# s4 0.0678f
C313 b2 Xcla0/Xs3/b 0.0522f
C314 s7 c8 0.00637f
C315 Xcla1/Xp01/in gnd 0.00302f
C316 Xcla1/Xc1_b/b Xcla1/Xg0/out 0.54527f
C317 Xcla0/Xc3_b/a_8_60# vdd 0.01619f
C318 Xcla0/Xg23/in Xcla0/Xg23_b/a_8_60# 0.02117f
C319 Xcla0/Xc4_b/c Xcla0/Xc4_b/e 0.67873f
C320 a6 vdd 2.50654f
C321 Xcla1/Xc1_b/b b4 1.34559f
C322 Xcla1/Xg23/in vdd 0.0296f
C323 Xcla1/Xp01/in Xcla1/Xc4_b/e 0.03751f
C324 Xcla1/Xc4_b/b a6 0.00795f
C325 Xcla0/Xp01_b/a vdd 0.10128f
C326 Xld_s3/out vdd 0.02947f
C327 b0 Xcla0/Xg0/out 0.00819f
C328 Xcla0/Xp23/in gnd 0.00262f
C329 vdd c8 0.0712f
C330 Xcla0/Xc4_b/c cin0 0.03231f
C331 b4 Xcla1/Xg0/out 0.00819f
C332 Xcla1/Xpor1/in gnd 0.04403f
C333 Xcla0/Xc3_b/b Xcla0/Xc3_b/a_8_12# 0.00121f
C334 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4_b/a 0.01736f
C335 a0 Xcla0/Xc4_b/e 0.00795f
C336 Xcla1/Xc4_b/c a5 0.00786f
C337 Xcla0/Xg3/out Xcla0/Xg23/in 0.02886f
C338 Xcla0/Xs2/b Xcla0/Xs2/a 0.14676f
C339 Xcla0/Xs2/b Xcla0/Xc4_b/c 0
C340 Xcla0/Xc4_b/a_8_60# vdd 0.01627f
C341 Xcla0/Xs1/a_14_12# Xcla0/Xs1/a 0.03774f
C342 Xcla0/Xc2/in Xcla0/Xc4_b/c 0.02115f
C343 Xld_s1/out gnd 0.02092f
C344 Xcla1/Xp2/a_14_12# vdd 0.02732f
C345 Xcla1/Xg1/out a5 0.01618f
C346 b7 c8 0.01684f
C347 vdd Xcla1/Xs2/a_14_12# 0.02732f
C348 Xcla0/Xs3/a_14_12# Xcla0/Xs3/a 0.03774f
C349 gnd Xcla1/Xs1/a_14_12# 0.01816f
C350 a0 cin0 0.01011f
C351 Xcla1/Xc3_b/b Xcla1/Xc3/in 0.0638f
C352 Xld_s7/out gnd 0.02092f
C353 Xcla0/Xp2/a_14_12# a2 0.03774f
C354 b6 Xcla1/Xs3/b 0.0522f
C355 Xcla1/Xg01_b/a_8_60# Xcla1/Xp01_b/a 0.0055f
C356 Xcla0/Xp23/in Xcla0/Xc4_b/b 0.03872f
C357 gnd Xcla0/Xs3/b 0.02241f
C358 Xcla0/Xc3_b/b Xcla0/Xp23_b/a 0.07239f
C359 Xld_s0/out gnd 0.02092f
C360 Xcla1/Xg23/in Xcla1/Xc4_b/a 0.03872f
C361 Xcla1/Xc3_b/b vdd 0.17901f
C362 Xcla0/Xp01/in Xcla0/Xp01_b/a 0.06363f
C363 Xcla1/Xc3_b/a_8_60# Xcla1/Xc4_b/c 0
C364 Xcla1/Xs2/b vdd 0.14788f
C365 Xcla0/Xg3/out gnd 0.23612f
C366 gnd Xcla1/Xs3/b 0.02241f
C367 Xld_s5/out s5 0.03872f
C368 Xcla1/Xc3_b/b Xcla1/Xc4_b/b 0.00795f
C369 Xcla1/Xpor0/in gnd 0.05599f
C370 a1 Xcla0/Xg1/in 0.06363f
C371 Xcla0/Xs1/b a0 0.00876f
C372 b6 Xcla1/c0 0.00795f
C373 gnd Xcla1/Xs0/a 0.01771f
C374 Xcla1/Xpor1/in b5 0.02942f
C375 Xcla0/Xc4_b/a_15_12# Xcla0/Xc4_b/a 0
C376 Xcla0/Xpor2/in vdd 0.0296f
C377 Xcla1/Xc3_b/a_35_60# Xcla1/Xc4_b/c 0
C378 Xcla1/Xc4_b/c Xcla1/Xc2_b/a_8_60# 0.00614f
C379 Xcla0/Xs0/a cin0 0.15686f
C380 Xcla1/Xc1_b/b Xcla1/Xp01/in 0.06173f
C381 Xcla1/Xg1/in vdd 0.07102f
C382 Xcla1/c0 gnd 0.13303f
C383 Xcla1/Xg2/out Xcla1/Xp23_b/a 0.07268f
C384 a4 gnd 0.01494f
C385 Xcla0/Xpor1_b/a_15_60# vdd 0
C386 Xcla1/Xp01/in Xcla1/Xg0/out 0
C387 Xcla0/Xc4_b/e vdd 0.35735f
C388 gnd Xld_s6/out 0.02092f
C389 Xcla1/c0 Xcla1/Xc4_b/e 1.02884f
C390 a4 Xcla1/Xc4_b/e 0.00795f
C391 Xcla1/Xg0/in vdd 0.07209f
C392 Xcla1/Xg23_b/a_8_60# Xcla1/Xg23/in 0.02117f
C393 Xcla1/Xc2/in Xcla1/Xs2/b 0.03751f
C394 vdd cin0 0.2507f
C395 Xcla0/Xs1/b Xcla0/Xs0/a 0.02716f
C396 Xcla0/Xc3_b/b a2 0.0967f
C397 Xld_c8/out vdd 0.02947f
C398 Xcla0/Xs2/b vdd 0.14788f
C399 Xcla0/Xc2/in vdd 0.03067f
C400 Xcla0/Xc2_b/a_15_12# gnd 0
C401 Xcla0/Xc1_b/a_15_12# cin0 0.00317f
C402 a3 b3 2.86287f
C403 Xcla1/c0 Xcla1/Xc3_b/a_8_12# 0.00564f
C404 Xcla0/Xg1/out vdd 0.11154f
C405 Xcla0/Xp23_b/a a2 0.00819f
C406 Xcla0/Xpor0_b/a_15_60# vdd 0
C407 Xcla0/Xs1/b vdd 0.17217f
C408 gnd a5 2.98806f
C409 Xcla0/Xs3/a_14_12# gnd 0.01816f
C410 Xcla1/c0 b5 0.00824f
C411 Xcla0/Xp01/in Xcla0/Xc4_b/e 0.03751f
C412 Xcla0/Xg2/out b2 0.01643f
C413 Xcla0/Xg3/in b3 0.0512f
C414 a5 Xcla1/Xp1/a_14_12# 0.03774f
C415 Xcla0/Xg2/in b2 0.06173f
C416 Xcla1/Xc4_b/e a5 0.00763f
C417 Xcla1/Xpor0/in Xcla1/Xc1_b/b 0.03872f
C418 Xcla1/Xc3/in Xcla1/Xg2/out 0.16389f
C419 Xcla0/Xp01/in cin0 0.00466f
C420 Xcla1/Xg2/out Xcla1/Xg2/in 0.03751f
C421 Xcla0/Xg2/out Xcla0/Xg23/in 0.00744f
C422 Xcla1/Xc2_b/a_15_12# gnd 0
C423 b1 Xcla0/Xc4_b/c 0.00824f
C424 Xcla1/Xg0/in Xcla1/Xg0_b/a_15_12# 0
C425 Xcla1/Xg2/out vdd 0.68322f
C426 Xcla1/Xc1_b/b Xcla1/c0 0.07753f
C427 Xcla1/Xc1_b/b a4 0.09693f
C428 Xcla1/Xpor0/in b4 0.01824f
C429 b4 Xcla1/Xs0/a 0.1364f
C430 Xcla1/Xc4_b/b Xcla1/Xg2/out 0.00824f
C431 a0 Xcla0/Xg0/out 0.00819f
C432 Xcla1/Xc1_b/a_8_60# vdd 0.01319f
C433 Xcla1/c0 Xcla1/Xg0/out 0.01503f
C434 a3 vdd 0.24721f
C435 a4 Xcla1/Xg0/out 0.00819f
C436 Xcla1/Xc3_b/a_8_60# Xcla1/Xc4_b/e 0.00564f
C437 Xcla1/Xg01_b/a_8_60# vdd 0.01319f
C438 Xld_s2/out gnd 0.02092f
C439 Xcla1/c0 b4 0.02022f
C440 a4 b4 2.88763f
C441 Xcla1/Xs0/a_14_12# vdd 0.02732f
C442 b5 a5 2.86287f
C443 Xcla0/Xg2/out gnd 0.02591f
C444 Xcla0/Xg3/in vdd 0.07102f
C445 Xcla0/Xp01_b/a a1 0.05201f
C446 Xcla0/Xc2_b/a_8_60# Xcla0/Xc4_b/c 0.00614f
C447 s0 Xld_s0/out 0.04215f
C448 Xcla0/Xg2/in gnd 0.00302f
C449 Xcla0/Xpor2/in Xcla0/Xc3_b/b 0.03872f
C450 Xcla0/Xc3_b/a_8_12# Xcla0/Xc4_b/e 0.0055f
C451 Xcla1/Xc4_b/e Xcla1/Xc2_b/a_8_60# 0.0055f
C452 Xcla0/Xc4_b/e Xcla0/Xc4_b/a 0
C453 Xcla0/Xg2/in Xcla0/Xg2_b/a_15_12# 0
C454 Xcla1/Xg1/out Xcla1/Xp01_b/a 0.11682f
C455 vdd Xcla1/Xc4/in 0.03492f
C456 Xcla0/Xs0/a_14_12# cin0 0.17765f
C457 Xcla1/Xp0/a_14_12# gnd 0.03015f
C458 Xcla1/Xp01_b/a_15_12# gnd 0
C459 Xcla0/Xc3_b/b Xcla0/Xc4_b/e 0.00772f
C460 Xcla0/Xc3_b/a_8_12# cin0 0.00564f
C461 Xcla1/Xc4_b/b Xcla1/Xc4/in 0.06645f
C462 gnd Xcla0/Xg01_b/a_15_12# 0
C463 cin0 Xcla0/Xc4_b/a 0
C464 b0 gnd 0.02979f
C465 Xcla1/Xpor2/in vdd 0.0296f
C466 gnd Xcla1/Xs1/a 0.0028f
C467 Xcla0/Xg2/out Xcla0/Xc4_b/b 0.00824f
C468 Xcla0/Xp3/a_14_12# b3 0.17765f
C469 Xcla0/Xs1/a_14_12# gnd 0.01816f
C470 Xcla0/Xg1/in Xcla0/Xg1/out 0.03872f
C471 Xcla1/Xg23/in Xcla1/Xg23_b/a_15_12# 0
C472 Xcla1/Xc3_b/b Xcla1/Xp23/in 0.04083f
C473 Xcla0/Xc3_b/b cin0 0.00795f
C474 Xcla1/Xp1/a_14_12# Xcla1/Xs1/a 0.0678f
C475 Xcla0/Xs2/b s2 0.1364f
C476 Xld_s6/out s6 0.04215f
C477 Xcla0/Xpor3/in gnd 0.04403f
C478 Xcla1/Xpor2/in Xcla1/Xpor2_b/a_15_60# 0
C479 gnd Xcla1/Xg1_b/a_15_12# 0
C480 Xcla1/Xpor3_b/a_15_60# vdd 0
C481 Xcla0/Xc3/in gnd 0.02415f
C482 b6 Xcla1/Xs2/a 0.1364f
C483 Xcla0/Xg0/out vdd 0.52411f
C484 a6 Xcla1/Xp2/a_14_12# 0.03774f
C485 gnd Xcla1/Xs1/b 0.03378f
C486 Xcla0/Xs1/b s1 0.1364f
C487 Xcla1/Xs3/a_14_12# gnd 0.01816f
C488 b1 vdd 0.24943f
C489 Xcla0/Xg01/in Xcla0/Xg01_b/a_15_12# 0
C490 gnd s4 0.03794f
C491 Xcla1/Xc4_b/a_8_60# vdd 0.01627f
C492 Xcla0/Xc1_b/a_8_60# vdd 0.01319f
C493 Xcla0/Xs1/a vdd 0.21276f
C494 Xcla1/Xc4_b/b Xcla1/Xc4_b/a_8_60# 0.00689f
C495 gnd Xcla1/Xs2/a 0.01771f
C496 Xcla1/c0 Xcla1/Xp01/in 0.00466f
C497 Xcla1/Xc4_b/a Xcla1/Xc4/in 0.20139f
C498 Xcla1/Xg23_b/a_8_60# Xcla1/Xg2/out 0.0055f
C499 Xcla1/Xc3_b/b a6 0.0967f
C500 gnd Xcla0/Xg1_b/a_15_12# 0
C501 a1 Xcla0/Xc4_b/e 0.00763f
C502 Xcla0/Xpor2/in Xcla0/Xpor2_b/a_15_60# 0
C503 Xcla0/Xg3/out Xcla0/Xg23_b/a_8_60# 0
C504 Xcla0/Xp3/a_14_12# vdd 0.02732f
C505 Xcla0/Xpor2/in a2 0.00557f
C506 b5 Xcla1/Xs1/a 0.1364f
C507 Xcla0/Xg0_b/a_15_12# cin0 0.00317f
C508 Xcla0/Xs3/a s3 0.01823f
C509 Xcla0/Xc2_b/a_8_60# vdd 0.01319f
C510 gnd Xcla0/Xpor0/in 0.05599f
C511 a1 cin0 0.00786f
C512 Xcla0/Xc4_b/e a2 0.00772f
C513 Xcla0/Xg0/out Xcla0/Xp01/in 0
C514 Xcla0/Xp0/a_14_12# cin0 0.00839f
C515 Xcla0/Xs3/a b3 0.1364f
C516 Xcla0/Xs2/b a1 0.01079f
C517 Xcla0/Xc4_b/e Xcla0/Xc3_b/a_8_60# 0.00564f
C518 Xcla0/Xs2/a Xcla0/Xs2/a_14_12# 0.03774f
C519 Xcla1/Xs2/b Xcla1/Xs2/a_14_12# 0.17765f
C520 cin0 a2 0.00795f
C521 Xcla0/Xc4_b/c b2 0.00772f
C522 Xcla1/c0 Xcla0/Xs3/b 0.00678f
C523 Xcla0/Xs2/a b2 0.1364f
C524 Xcla0/Xc4_b/a_8_12# gnd 0.0355f
C525 a1 Xcla0/Xg1/out 0.01618f
C526 Xcla0/Xg01_b/a_8_60# vdd 0.01319f
C527 b4 Xcla1/Xp0/a_14_12# 0.17765f
C528 Xcla1/Xp01_b/a gnd 0.04699f
C529 Xcla0/Xc3_b/a_8_60# cin0 0.0055f
C530 a3 Xcla0/Xp23_b/a 0.05201f
C531 Xcla1/c0 Xcla0/Xg3/out 0.0235f
C532 Xcla1/Xc3/in Xcla1/Xc4_b/c 0.0315f
C533 Xcla0/Xs1/b Xcla0/Xp0/a_14_12# 0.00369f
C534 Xcla0/Xc4_b/c Xcla0/Xc4_b/a_35_60# 0.00471f
C535 Xcla0/Xp01_b/a cin0 0
C536 Xcla0/Xc4_b/a_8_60# Xcla0/Xc4_b/e 0.00564f
C537 Xcla1/Xpor0/in Xcla1/c0 0.00427f
C538 Xcla1/Xpor0/in a4 0.00557f
C539 Xcla1/Xpor1/in a5 0.00557f
C540 Xcla1/c0 Xcla1/Xs0/a 0.15686f
C541 a4 Xcla1/Xs0/a 0.01823f
C542 Xld_c8/out c8 0.03872f
C543 Xcla1/Xc4_b/c vdd 0.22164f
C544 Xcla0/Xc4_b/a_8_12# Xcla0/Xc4_b/b 0.00121f
C545 Xcla0/Xc4_b/a_8_60# cin0 0.0055f
C546 b1 Xcla0/Xg1/in 0.0512f
C547 Xcla1/Xg1/out vdd 0.11154f
C548 Xcla1/Xc4_b/b Xcla1/Xc4_b/c 0.46251f
C549 Xcla0/Xp01_b/a Xcla0/Xg1/out 0.11682f
C550 b6 Xcla1/Xp23_b/a 0.00819f
C551 b4 Xcla1/Xs1/b 0.01295f
C552 Xcla0/Xs3/a vdd 0.21276f
C553 Xcla1/c0 a4 0.01011f
C554 Xcla1/Xc1/in Xcla1/Xc1_b/a_8_60# 0.02117f
C555 Xcla1/Xp3/a_14_12# Xcla1/Xs3/a 0.0678f
C556 gnd Xcla0/Xc4_b/c 0.05464f
C557 gnd Xcla0/Xs2/a 0.01771f
C558 Xcla0/Xs3/a_14_12# Xcla0/Xs3/b 0.17765f
C559 Xcla1/Xg01/in Xcla1/Xp01_b/a 0.03056f
C560 Xcla0/Xg2/out Xcla0/Xc3_b/a_35_60# 0
C561 Xcla1/Xp23_b/a gnd 0.04699f
C562 Xcla1/Xp01_b/a b5 0.52914f
C563 s1 Xcla0/Xs1/a 0.01823f
C564 Xcla1/Xp3/a_14_12# a7 0.03774f
C565 gnd s3 0.0232f
C566 Xcla1/Xpor3/in Xcla1/Xp23_b/a 0.03872f
C567 b0 Xcla0/Xc1_b/b 1.34559f
C568 a0 gnd 0.01494f
C569 Xcla1/Xg2/out a6 0.01614f
C570 Xcla1/Xg23/in Xcla1/Xg2/out 0.00744f
C571 Xcla1/Xg3_b/a_15_12# Xcla1/Xg3/in 0
C572 b0 Xcla0/Xg0/in 0.06173f
C573 Xcla1/Xc2/in Xcla1/Xc4_b/c 0.02115f
C574 Xcla1/Xs3/a gnd 0.0028f
C575 Xcla1/Xp01/in Xcla1/Xp01_b/a_15_12# 0
C576 Xcla0/Xs2/a_14_12# vdd 0.02732f
C577 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4/in 0.05213f
C578 Xcla1/Xc4_b/a Xcla1/Xc4_b/c 0.15328f
C579 Xcla0/Xc4_b/b Xcla0/Xc4_b/c 0.46251f
C580 Xcla0/Xg01/in Xcla0/Xc4_b/c 0.03751f
C581 Xcla0/Xc1/in vdd 0.0296f
C582 s6 Xcla1/Xs2/a 0.01823f
C583 Xcla1/Xc1_b/b Xcla1/Xp01_b/a 0.07239f
C584 b2 vdd 0.29838f
C585 gnd b3 0.05215f
C586 Xcla1/c0 a5 0.00786f
C587 gnd a7 2.98025f
C588 Xcla1/c0 Xcla0/Xs3/a_14_12# 0.00834f
C589 Xcla0/Xc4_b/e cin0 1.02884f
C590 Xcla0/Xg2/out Xcla0/Xg23_b/a_8_60# 0.0055f
C591 Xcla1/Xp01_b/a Xcla1/Xg0/out 0.08308f
C592 Xcla0/Xc1/in Xcla0/Xc1_b/a_15_12# 0
C593 Xcla1/Xpor1/in Xcla1/Xpor1_b/a_15_60# 0
C594 Xcla0/Xc4_b/a_35_60# vdd 0.03728f
C595 Xcla0/Xc3_b/a_35_60# Xcla0/Xc3/in 0.03718f
C596 b4 Xcla1/Xp01_b/a 0.00819f
C597 Xcla1/Xpor3/in a7 0.00557f
C598 Xcla0/Xg23/in vdd 0.0296f
C599 Xcla0/Xc2/in Xcla0/Xc4_b/e 0.00744f
C600 b6 Xcla1/Xg2/in 0.06173f
C601 Xcla1/Xp3/a_14_12# vdd 0.02732f
C602 gnd Xcla0/Xs0/a 0.01771f
C603 Xcla0/Xg3/out Xcla0/Xg2/out 0.18146f
C604 gnd s7 0.0232f
C605 Xcla0/Xc2/in cin0 0.03056f
C606 Xcla1/Xc3_b/a_8_60# Xcla1/c0 0.0055f
C607 Xcla1/Xc3/in gnd 0.02415f
C608 a1 b1 2.86287f
C609 gnd Xcla1/Xg2/in 0.00302f
C610 b6 vdd 0.29838f
C611 Xcla1/Xpor2/in a6 0.00557f
C612 Xcla1/Xp23/in Xcla1/Xp23_b/a_15_12# 0
C613 c8 Xcla1/Xc4/in 0.03629f
C614 Xcla1/Xc3_b/b Xcla1/Xg2/out 1.16723f
C615 Xcla0/Xc4/in Xcla0/Xc4_b/a_35_60# 0.03718f
C616 Xcla1/Xc4_b/b b6 0.00795f
C617 Xcla1/Xp3/a_14_12# b7 0.17765f
C618 a1 Xcla0/Xs1/a 0.01823f
C619 Xcla1/Xs1/a_14_12# Xcla1/Xs1/a 0.03774f
C620 Xcla0/Xs2/b Xcla0/Xc2/in 0.03751f
C621 gnd Xcla1/Xg3/in 0.00243f
C622 gnd vdd 0.27106f
C623 Xcla0/Xs1/b cin0 0.00368f
C624 Xcla0/Xc1_b/b Xcla0/Xpor0/in 0.03872f
C625 Xcla1/c0 Xcla1/Xc2_b/a_8_60# 0.0055f
C626 Xcla0/Xp2/a_14_12# b2 0.17765f
C627 Xcla1/Xc4_b/b gnd 0.03367f
C628 Xcla1/Xp1/a_14_12# vdd 0.02732f
C629 Xcla1/Xp0/a_14_12# Xcla1/Xs0/a 0.0678f
C630 Xcla1/Xc4_b/e vdd 0.35735f
C631 Xcla0/Xg0/out Xcla0/Xp01_b/a 0.08308f
C632 Xcla0/Xc3/in Xcla0/Xs3/b 0.03629f
C633 gnd Xcla0/Xc1_b/a_15_12# 0
C634 Xcla1/Xs1/b Xcla1/Xs1/a_14_12# 0.17765f
C635 Xcla1/Xpor3/in vdd 0.0296f
C636 Xcla1/Xc4_b/b Xcla1/Xc4_b/e 0.01061f
C637 gnd b7 0.04358f
C638 Xcla0/Xp01_b/a b1 0.52914f
C639 Xcla1/Xc1/in Xcla1/Xc1_b/a_15_12# 0
C640 Xcla1/Xp23_b/a Xcla1/Xg3/out 0.11682f
C641 Xcla0/Xp1/a_14_12# vdd 0.02732f
C642 Xcla0/Xc4/in gnd 0.00333f
C643 Xcla1/c0 Xcla1/Xp0/a_14_12# 0.00839f
C644 a4 Xcla1/Xp0/a_14_12# 0.03774f
C645 Xcla1/c0 Xcla1/Xp01_b/a_15_12# 0.00317f
C646 Xcla1/Xc3/in Xcla1/Xc3_b/a_8_12# 0.05213f
C647 Xcla1/Xc4_b/a_35_60# vdd 0.03728f
C648 Xcla0/Xc4_b/b vdd 0.12417f
C649 Xcla0/Xg01/in vdd 0.03067f
C650 Xcla1/Xpor3/in b7 0.02942f
C651 Xcla1/Xc4_b/b Xcla1/Xc4_b/a_35_60# 0.01325f
C652 Xcla1/Xpor2/in Xcla1/Xc3_b/b 0.03872f
C653 Xcla1/Xp01/in Xcla1/Xp01_b/a 0.06363f
C654 Xcla1/Xs3/a_14_12# Xcla1/Xs3/b 0.17765f
C655 Xcla1/Xc2/in gnd 0.02398f
C656 Xcla1/Xs0/a Xcla1/Xs1/b 0.02716f
C657 Xcla0/Xp01/in gnd 0.00302f
C658 Xcla1/Xs2/a Xcla1/Xs3/b 0.01789f
C659 Xcla1/Xg01/in vdd 0.03067f
C660 Xcla1/Xs0/a s4 0.01823f
C661 s2 Xcla0/Xs2/a_14_12# 0.0678f
C662 Xcla1/Xc4_b/a gnd 0.02369f
C663 b5 vdd 0.24943f
C664 gnd Xcla0/Xp2/a_14_12# 0.03015f
C665 Xcla0/Xc4/in Xcla0/Xc4_b/b 0.06645f
C666 Xcla1/Xg3/out a7 0.01618f
C667 Xcla1/Xc2/in Xcla1/Xc4_b/e 0.00744f
C668 Xcla0/Xc4_b/c Xcla0/Xc3_b/a_15_12# 0.00255f
C669 Xcla1/Xg2_b/a_15_12# Xcla1/Xg2/in 0
C670 Xcla1/Xpor1/in Xcla1/Xp01_b/a 0.03872f
C671 Xcla1/c0 Xcla1/Xs1/b 0.00368f
C672 a4 Xcla1/Xs1/b 0.00876f
C673 Xcla1/Xc4_b/a Xcla1/Xc4_b/e 0
C674 Xcla1/c0 s4 0.1364f
C675 gnd Xcla1/Xg0_b/a_15_12# 0
C676 Xcla0/Xc3_b/b b2 1.46082f
C677 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4_b/c 0.0082f
C678 Xcla0/Xc4_b/a_35_60# Xcla0/Xc4_b/a 0
C679 Xcla0/Xp01_b/a Xcla0/Xg01_b/a_8_60# 0.0055f
C680 Xcla0/Xg23/in Xcla0/Xc4_b/a 0.03872f
C681 Xcla1/Xc4_b/a_35_60# Xcla1/Xc4_b/a 0
C682 Xcla1/Xc1_b/b vdd 0.25192f
C683 Xcla1/Xc3_b/a_35_60# Xcla1/Xc3_b/a_8_60# 0
C684 Xcla0/Xc3_b/a_35_60# Xcla0/Xc4_b/c 0
C685 a5 Xcla1/Xs1/a 0.01823f
C686 Xcla0/Xp23_b/a b2 0.00819f
C687 Xcla0/Xpor1/in vdd 0.0296f
C688 gnd Xcla0/Xg1/in 0.00243f
C689 Xcla1/Xg0/out vdd 0.52411f
C690 Xcla0/Xg0/out Xcla0/Xc4_b/e 0.01279f
C691 a0 Xcla0/Xc1_b/b 0.09693f
C692 a0 Xcla0/Xg0/in 0.06363f
C693 b1 Xcla0/Xc4_b/e 0.00801f
C694 b4 vdd 0.29838f
C695 Xcla1/Xg3/out Xcla1/Xg3/in 0.03872f
C696 a6 Xcla1/Xc4_b/c 0.00772f
C697 gnd Xcla0/Xs0/a_14_12# 0.03015f
C698 Xcla1/Xg3/out vdd 0.11191f
C699 Xcla0/Xg0/out cin0 0.01503f
C700 gnd Xcla0/Xc3_b/a_8_12# 0.04733f
C701 Xcla0/Xp23_b/a Xcla0/Xg23/in 0.03056f
C702 s0 Xcla0/Xs0/a 0.01823f
C703 gnd s2 0.03794f
C704 gnd Xcla0/Xc4_b/a 0.02369f
C705 s1 gnd 0.0232f
C706 b1 cin0 0.00824f
C707 Xcla0/Xg2/in Xcla0/Xg2/out 0.03751f
C708 Xcla0/Xc1_b/a_8_60# cin0 0.0055f
C709 gnd Xld_s4/out 0.02092f
C710 Xcla0/Xc3_b/b gnd 0.03666f
C711 Xcla0/Xs2/b b1 0.02102f
C712 Xcla1/Xg3/out b7 0.01666f
C713 gnd s5 0.0232f
C714 Xcla1/c0 Xcla1/Xp01_b/a 0
C715 a4 Xcla1/Xp01_b/a 0.00819f
C716 Xcla0/Xs2/b Xcla0/Xs1/a 0.01033f
C717 Xcla0/Xg0/out Xcla0/Xg1/out 0.18146f
C718 Xcla0/Xc2_b/a_8_60# Xcla0/Xc4_b/e 0.0055f
C719 Xcla0/Xg3/in a3 0.06363f
C720 Xcla0/Xp01/in Xcla0/Xp01_b/a_15_12# 0
C721 Xcla0/Xs2/a Xcla0/Xs3/b 0.01789f
C722 s0 vdd 0.04407f
C723 s6 vdd 0.06488f
C724 b1 Xcla0/Xg1/out 0.01666f
C725 Xcla0/Xp23_b/a gnd 0.04699f
C726 Xld_s5/out gnd 0.02092f
C727 Xcla0/Xc2_b/a_8_60# cin0 0.0055f
C728 Xcla0/Xc4_b/b Xcla0/Xc4_b/a 0.00895f
C729 b2 a2 2.88763f
C730 Xcla0/Xs1/b Xcla0/Xs1/a 0.14219f
C731 Xcla0/Xc3_b/b Xcla0/Xc4_b/b 0.00795f
C732 s3 Xcla0/Xs3/b 0.1364f
C733 Xcla0/Xc2_b/a_8_60# Xcla0/Xc2/in 0.02117f
C734 Xcla1/Xc4_b/c Xcla1/Xs2/b 0
C735 Xcla1/Xc3_b/b Xcla1/Xc4_b/c 0.23507f
C736 Xcla0/Xg2/out Xcla0/Xc3/in 0.16389f
C737 Xcla0/Xc1_b/b vdd 0.25192f
C738 Xcla0/Xg0/in vdd 0.07209f
C739 Xcla0/Xp23_b/a_15_12# gnd 0
C740 Xcla1/Xp23/in gnd 0.00262f
C741 Xcla0/Xc4_b/a_15_12# gnd 0
C742 gnd Xcla0/Xg0_b/a_15_12# 0
C743 Xcla0/Xc3_b/a_35_60# vdd 0.03723f
C744 Xcla1/Xp01/in vdd 0.07209f
C745 Xcla1/Xp01_b/a a5 0.05201f
C746 Xcla1/Xs3/a Xcla1/Xs3/b 0.14219f
C747 Xcla1/Xc1/in gnd 0.03555f
C748 Xcla1/Xc4_b/a_8_12# gnd 0.0355f
C749 gnd a1 2.98806f
C750 Xcla1/Xg1/out Xcla1/Xg1/in 0.03872f
C751 Xcla0/Xg3/out b3 0.01666f
C752 Xcla1/Xp0/a_14_12# Xcla1/Xs1/b 0.00369f
C753 Xcla0/Xg23_b/a_15_12# Xcla0/Xg23/in 0
C754 gnd Xcla0/Xp0/a_14_12# 0.03015f
C755 Xcla1/c0 s3 0.00637f
C756 Xcla1/Xc4_b/a_8_12# Xcla1/Xc4_b/e 0.0055f
C757 Xcla0/Xp23/in vdd 0.07102f
C758 Xcla1/Xp3/a_14_12# c8 0.00834f
C759 Xcla1/Xpor1/in vdd 0.0296f
C760 b6 a6 2.88763f
C761 Xcla0/Xc4_b/a_8_60# Xcla0/Xc4_b/a_35_60# 0
C762 Xcla1/Xs1/b Xcla1/Xs1/a 0.14219f
C763 gnd a2 0.01494f
C764 Xld_s7/out s7 0.03872f
C765 Xcla0/Xg01_b/a_8_60# Xcla0/Xg1/out 0
C766 Xcla0/Xpor3/in Xcla0/Xpor3_b/a_15_60# 0
C767 Xcla1/Xc4_b/a Xcla1/Xc4_b/a_15_12# 0
C768 Xcla1/Xg23_b/a_8_60# Xcla1/Xg3/out 0
C769 a1 Xcla0/Xp1/a_14_12# 0.03774f
C770 Xld_s1/out vdd 0.02947f
C771 Xcla0/Xp01/in Xcla0/Xc1_b/b 0.06173f
C772 Xcla1/c0 b3 0.01684f
C773 Xcla1/Xpor0_b/a_15_60# Xcla1/Xpor0/in 0
C774 a6 gnd 0.01494f
C775 Xcla0/Xp3/a_14_12# a3 0.03774f
C776 Xcla1/Xg23/in gnd 0.02358f
C777 vdd Xcla0/Xg23_b/a_8_60# 0.01319f
C778 gnd Xcla1/Xg23_b/a_15_12# 0
C779 vdd Xcla1/Xs1/a_14_12# 0.02732f
C780 gnd Xcla0/Xp01_b/a 0.04699f
C781 Xld_s7/out vdd 0.02947f
C782 s7 Xcla1/Xs3/b 0.1364f
C783 Xcla0/Xg23_b/a_15_12# gnd 0
C784 Xld_s3/out gnd 0.02092f
C785 Xcla1/Xc3/in Xcla1/Xs3/b 0.03629f
C786 gnd c8 0.05093f
C787 vdd Xcla0/Xs3/b 0.18107f
C788 b6 Xcla1/Xp2/a_14_12# 0.17765f
C789 Xcla1/Xc4_b/e a6 0.00772f
C790 Xcla0/Xc4_b/b a2 0.00795f
C791 Xcla0/Xpor2/in b2 0.01824f
C792 b0 Xcla0/Xpor0/in 0.01824f
C793 Xld_s0/out vdd 0.02947f
C794 Xcla0/Xg3/out vdd 0.11191f
C795 gnd Xcla1/Xp2/a_14_12# 0.03015f
C796 vdd Xcla1/Xs3/b 0.18107f
C797 s0 Xcla0/Xs0/a_14_12# 0.0678f
C798 Xcla0/Xs3/a_14_12# s3 0.0678f
C799 gnd Xcla1/Xs2/a_14_12# 0.03015f
C800 Xcla1/Xpor0/in vdd 0.0296f
C801 Xcla1/Xg01_b/a_15_12# gnd 0
C802 Xcla0/Xc4_b/e b2 0.00772f
C803 Xcla1/Xs0/a vdd 0.21283f
C804 Xcla1/Xc3_b/b b6 1.46082f
C805 Xcla0/Xp01_b/a Xcla0/Xg01/in 0.03056f
C806 Xcla0/Xc3_b/a_8_12# Xcla0/Xc3_b/a_15_12# 0.01498f
C807 Xcla0/Xg0/out Xcla0/Xc1_b/a_8_60# 0.00613f
C808 Xcla0/Xc1/in cin0 0.03865f
C809 Xcla1/Xc1_b/b Xcla1/Xc1/in 0.00744f
C810 b2 cin0 0.00795f
C811 Xcla0/Xs2/b Xcla0/Xs2/a_14_12# 0.17765f
C812 Xcla1/c0 vdd 0.32646f
C813 b1 Xcla0/Xs1/a 0.1364f
C814 Xcla1/Xc3_b/b gnd 0.03666f
C815 a4 vdd 2.50644f
C816 gnd Xcla1/Xs2/b 0.06209f
C817 Xcla0/Xc4_b/a_8_60# Xcla0/Xc4_b/b 0.00689f
C818 Xcla1/Xg2/out Xcla1/Xc4_b/c 0.19204f
C819 Xcla1/Xc4_b/b Xcla1/c0 0.01086f
C820 Xcla0/Xpor1/in a1 0.00557f
C821 Xld_s6/out vdd 0.02947f
C822 Xcla1/Xs2/b Xcla1/Xp1/a_14_12# 0.01042f
C823 Xcla1/Xc1/in Xcla1/Xg0/out 0.02112f
C824 Xcla1/Xc3_b/b Xcla1/Xc4_b/e 0.00772f
C825 Xcla0/Xp2/a_14_12# Xcla0/Xs3/b 0
C826 Xcla0/Xg2/out Xcla0/Xc4_b/c 0.19204f
C827 Xcla0/Xpor2/in gnd 0.05599f
C828 Xcla1/Xg1/out Xcla1/Xg01_b/a_8_60# 0
C829 Xcla1/c0 Xcla0/Xc4/in 0.03629f
C830 Xcla0/Xs1/b Xcla0/Xc1/in 0.03872f
C831 Xcla0/Xs3/a a3 0.01823f
C832 gnd Xcla1/Xg1/in 0.00243f
C833 Xcla0/Xc3_b/b Xcla0/Xc3_b/a_35_60# 0.00567f
C834 Xcla1/Xg01_b/a_15_12# Xcla1/Xg01/in 0
C835 gnd Xcla0/Xc4_b/e 0.05115f
C836 Xld_c8/out 0 0.16889f 
C837 Xcla1/Xc4_b/e 0 2.0417f 
C838 Xcla1/Xp01/in 0 0.49436f 
C839 Xcla1/Xg01_b/a_8_60# 0 0.04267f 
C840 Xcla1/Xg1/out 0 1.87699f 
C841 Xcla1/Xc4_b/b 0 1.08494f 
C842 Xcla1/Xp23/in 0 0.53423f 
C843 Xcla1/Xc3_b/a_8_12# 0 0.07884f 
C844 Xcla1/Xc3/in 0 1.40312f 
C845 Xcla1/Xc3_b/a_35_60# 0 0.03976f 
C846 Xcla1/Xc3_b/a_8_60# 0 0.05237f 
C847 b4 0 3.61335f 
C848 a4 0 2.87067f 
C849 Xcla1/Xpor3/in 0 0.57002f 
C850 Xcla1/Xg01/in 0 0.61914f 
C851 Xcla1/Xc3_b/b 0 2.4488f 
C852 Xcla1/Xpor2/in 0 0.56412f 
C853 b6 0 4.15942f 
C854 Xcla1/Xc4_b/a 0 1.06432f 
C855 Xcla1/Xg23/in 0 0.6541f 
C856 Xcla1/Xpor1/in 0 0.57002f 
C857 a6 0 3.52266f 
C858 Xcla1/Xc1_b/b 0 2.21038f 
C859 Xcla1/Xpor0/in 0 0.56412f 
C860 Xcla1/Xp23_b/a 0 3.57758f 
C861 Xcla1/Xs3/b 0 2.6833f 
C862 c8 0 1.97329f 
C863 Xcla1/Xs2/b 0 2.48161f 
C864 Xcla1/Xs1/b 0 2.25719f 
C865 Xcla1/Xg3/in 0 0.52622f 
C866 Xcla1/Xg2/out 0 3.28425f 
C867 Xcla1/Xg2/in 0 0.48634f 
C868 Xcla1/Xg0/out 0 2.21752f 
C869 Xcla1/Xg0/in 0 0.48634f 
C870 Xcla1/Xg23_b/a_8_60# 0 0.04267f 
C871 Xcla1/Xg3/out 0 2.37684f 
C872 Xcla1/Xc2/in 0 0.61914f 
C873 Xcla1/Xc2_b/a_8_60# 0 0.04267f 
C874 Xcla1/Xc4_b/c 0 2.83884f 
C875 Xcla1/Xs3/a 0 1.33202f 
C876 Xcla1/Xp3/a_14_12# 0 0.4192f 
C877 a7 0 2.53637f 
C878 b5 0 3.32895f 
C879 a5 0 2.27111f 
C880 Xcla1/Xg1/in 0 0.52622f 
C881 Xcla1/Xs2/a 0 1.31899f 
C882 Xcla1/Xp2/a_14_12# 0 0.4192f 
C883 Xcla1/Xc4_b/a_8_12# 0 0.07884f 
C884 Xcla1/Xc4/in 0 1.35874f 
C885 Xcla1/Xc4_b/a_35_60# 0 0.03976f 
C886 Xcla1/Xc4_b/a_8_60# 0 0.05237f 
C887 Xcla1/Xs1/a 0 1.33202f 
C888 Xcla1/Xp1/a_14_12# 0 0.4192f 
C889 Xcla1/Xs0/a 0 1.31899f 
C890 Xcla1/Xp0/a_14_12# 0 0.4192f 
C891 s6 0 1.60558f 
C892 Xcla1/Xs2/a_14_12# 0 0.4192f 
C893 s7 0 1.94023f 
C894 Xcla1/Xs3/a_14_12# 0 0.4192f 
C895 s5 0 1.93757f 
C896 Xcla1/Xs1/a_14_12# 0 0.4192f 
C897 b7 0 4.14188f 
C898 s4 0 1.60558f 
C899 Xcla1/Xs0/a_14_12# 0 0.4192f 
C900 Xcla1/Xp01_b/a 0 2.64737f 
C901 Xcla1/Xc1/in 0 0.6502f 
C902 Xcla1/Xc1_b/a_8_60# 0 0.04267f 
C903 Xcla1/c0 0 8.34654f 
C904 Xcla0/Xc4_b/e 0 2.0417f 
C905 Xcla0/Xp01/in 0 0.49436f 
C906 Xcla0/Xg01_b/a_8_60# 0 0.04267f 
C907 Xcla0/Xg1/out 0 1.87699f 
C908 Xcla0/Xc4_b/b 0 1.08494f 
C909 Xcla0/Xp23/in 0 0.53423f 
C910 Xcla0/Xc3_b/a_8_12# 0 0.07884f 
C911 Xcla0/Xc3/in 0 1.40312f 
C912 Xcla0/Xc3_b/a_35_60# 0 0.03976f 
C913 Xcla0/Xc3_b/a_8_60# 0 0.05237f 
C914 b0 0 3.61335f 
C915 a0 0 2.87067f 
C916 Xcla0/Xpor3/in 0 0.57002f 
C917 Xcla0/Xg01/in 0 0.61914f 
C918 Xcla0/Xc3_b/b 0 2.4488f 
C919 Xcla0/Xpor2/in 0 0.56412f 
C920 b2 0 4.15942f 
C921 Xcla0/Xc4_b/a 0 1.06432f 
C922 Xcla0/Xg23/in 0 0.6541f 
C923 Xcla0/Xpor1/in 0 0.57002f 
C924 a2 0 3.52266f 
C925 gnd 0 67.7272f 
C926 Xcla0/Xc1_b/b 0 2.21038f 
C927 Xcla0/Xpor0/in 0 0.56412f 
C928 vdd 0 0.32837p 
C929 Xcla0/Xp23_b/a 0 3.57758f 
C930 Xcla0/Xs3/b 0 2.6833f 
C931 Xcla0/Xs2/b 0 2.48161f 
C932 Xcla0/Xs1/b 0 2.25719f 
C933 Xcla0/Xg3/in 0 0.52622f 
C934 Xcla0/Xg2/out 0 3.28425f 
C935 Xcla0/Xg2/in 0 0.48634f 
C936 Xcla0/Xg0/out 0 2.21752f 
C937 Xcla0/Xg0/in 0 0.48634f 
C938 Xcla0/Xg23_b/a_8_60# 0 0.04267f 
C939 Xcla0/Xg3/out 0 2.37684f 
C940 Xcla0/Xc2/in 0 0.61914f 
C941 Xcla0/Xc2_b/a_8_60# 0 0.04267f 
C942 Xcla0/Xc4_b/c 0 2.83884f 
C943 Xcla0/Xs3/a 0 1.33202f 
C944 Xcla0/Xp3/a_14_12# 0 0.4192f 
C945 a3 0 2.53637f 
C946 b1 0 3.32895f 
C947 a1 0 2.27111f 
C948 Xcla0/Xg1/in 0 0.52622f 
C949 Xcla0/Xs2/a 0 1.31899f 
C950 Xcla0/Xp2/a_14_12# 0 0.4192f 
C951 Xcla0/Xc4_b/a_8_12# 0 0.07884f 
C952 Xcla0/Xc4/in 0 1.35874f 
C953 Xcla0/Xc4_b/a_35_60# 0 0.03976f 
C954 Xcla0/Xc4_b/a_8_60# 0 0.05237f 
C955 Xcla0/Xs1/a 0 1.33202f 
C956 Xcla0/Xp1/a_14_12# 0 0.4192f 
C957 Xcla0/Xs0/a 0 1.31899f 
C958 Xcla0/Xp0/a_14_12# 0 0.4192f 
C959 s2 0 1.60558f 
C960 Xcla0/Xs2/a_14_12# 0 0.4192f 
C961 s3 0 1.93757f 
C962 Xcla0/Xs3/a_14_12# 0 0.4192f 
C963 s1 0 1.93757f 
C964 Xcla0/Xs1/a_14_12# 0 0.4192f 
C965 b3 0 4.14188f 
C966 s0 0 1.60823f 
C967 Xcla0/Xs0/a_14_12# 0 0.4192f 
C968 Xcla0/Xp01_b/a 0 2.64737f 
C969 Xcla0/Xc1/in 0 0.6502f 
C970 Xcla0/Xc1_b/a_8_60# 0 0.04267f 
C971 cin0 0 5.7873f 
C972 Xld_s7/out 0 0.16889f 
C973 Xld_s6/out 0 0.16889f 
C974 Xld_s4/out 0 0.16889f 
C975 Xld_s5/out 0 0.16889f 
C976 Xld_s3/out 0 0.16889f 
C977 Xld_s2/out 0 0.16889f 
C978 Xld_s1/out 0 0.16889f 
C979 Xld_s0/out 0 0.16889f 
.ends cla_8bit_baseline
