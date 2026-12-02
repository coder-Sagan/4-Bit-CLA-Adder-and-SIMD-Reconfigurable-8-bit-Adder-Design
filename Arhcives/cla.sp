* 4-Bit CLA Subcircuit
.include gates.sp

.subckt cla_4bit s0 s1 s2 s3 c4 a0 a1 a2 a3 b0 b1 b2 b3 c0 vdd gnd

    $ STAGE 1: Pi and Gi (All 1X)
    Xp0 p0 a0 b0 vdd gnd xor2 WN={minW} WP={2*minW}
    Xp1 p1 a1 b1 vdd gnd xor2 WN={minW} WP={2*minW}
    Xp2 p2 a2 b2 vdd gnd xor2 WN={minW} WP={2*minW}
    Xp3 p3 a3 b3 vdd gnd xor2 WN={minW} WP={2*minW}

    Xg0_b g0_b a0 b0 vdd gnd nand2 WI={minW}
    Xg0   g0   g0_b  vdd gnd inv_cell WI={minW}

    Xg1_b g1_b a1 b1 vdd gnd nand2 WI={minW}
    Xg1   g1   g1_b  vdd gnd inv_cell WI={minW}

    Xg2_b g2_b a2 b2 vdd gnd nand2 WI={minW}
    Xg2   g2   g2_b  vdd gnd inv_cell WI={minW}

    Xg3_b g3_b a3 b3 vdd gnd nand2 WI={minW}
    Xg3   g3   g3_b  vdd gnd inv_cell WI={minW}

    $ STAGE 2: 2-Bit Group P/G (Group 0-1 buffers 2X; Group 2-3 1X)
    Xp01_b p01_b p1 p0    vdd gnd nand2 WI={minW}
    Xp01   p01   p01_b    vdd gnd inv_cell WI={2*minW}

    Xg01_b g01_b p1 g0 g1 vdd gnd aoi21 WI={minW}
    Xg01   g01   g01_b    vdd gnd inv_cell WI={2*minW}

    Xp23_b p23_b p3 p2    vdd gnd nand2 WI={minW}
    Xp23   p23   p23_b    vdd gnd inv_cell WI={minW}

    Xg23_b g23_b p3 g2 g3 vdd gnd aoi21 WI={minW}
    Xg23   g23   g23_b    vdd gnd inv_cell WI={minW}

    $ STAGE 3: Parallel Carry Generation (1X logic; 2X buffers on c2, c3, c4)
    Xc1_b c1_b c0 p0 g0 vdd gnd aoi21 WI={minW}
    Xc1   c1   c1_b     vdd gnd inv_cell WI={minW}

    Xc2_b c2_b c0 p01 g01 vdd gnd aoi21 WI={minW}
    Xc2   c2   c2_b       vdd gnd inv_cell WI={2*minW}

    Xc3_b c3_b g2 p2 g01 c0 p01 vdd gnd carry_gate WI={minW}
    Xc3   c3   c3_b             vdd gnd inv_cell WI={2*minW}

    Xc4_b c4_b g23 p23 g01 c0 p01 vdd gnd carry_gate WI={minW}
    Xc4   c4   c4_b               vdd gnd inv_cell WI={2*minW}

    $ STAGE 4: Final Sum Generation (All 1X - zero XOR tiling needed in Magic)
    Xs0 s0 p0 c0 vdd gnd xor2 WN={minW} WP={2*minW}
    Xs1 s1 p1 c1 vdd gnd xor2 WN={minW} WP={2*minW}
    Xs2 s2 p2 c2 vdd gnd xor2 WN={minW} WP={2*minW}
    Xs3 s3 p3 c3 vdd gnd xor2 WN={minW} WP={2*minW}

.ends cla_4bit
