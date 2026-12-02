* Temporary 4-Bit CLA Variant: OR-Propagate Carry Tree + Dual-XOR Sum Block
.include gates.sp

.subckt cla_4bit s0 s1 s2 s3 c4 a0 a1 a2 a3 b0 b1 b2 b3 c0 vdd gnd

    * STAGE 1A: Carry-Tree Propagate using OR gates (Pi_or = Ai + Bi)
    Xpor0_b p0_or_b a0 b0 vdd gnd nor2 WI={minW}
    Xpor0   p0_or   p0_or_b  vdd gnd inv_cell WI={minW}

    Xpor1_b p1_or_b a1 b1 vdd gnd nor2 WI={minW}
    Xpor1   p1_or   p1_or_b  vdd gnd inv_cell WI={minW}

    Xpor2_b p2_or_b a2 b2 vdd gnd nor2 WI={minW}
    Xpor2   p2_or   p2_or_b  vdd gnd inv_cell WI={minW}

    Xpor3_b p3_or_b a3 b3 vdd gnd nor2 WI={minW}
    Xpor3   p3_or   p3_or_b  vdd gnd inv_cell WI={minW}

    * STAGE 1B: Carry Generate (Gi = Ai * Bi)
    Xg0_b g0_b a0 b0 vdd gnd nand2 WI={minW}
    Xg0   g0   g0_b  vdd gnd inv_cell WI={2*minW}

    Xg1_b g1_b a1 b1 vdd gnd nand2 WI={minW}
    Xg1   g1   g1_b  vdd gnd inv_cell WI={minW}

    Xg2_b g2_b a2 b2 vdd gnd nand2 WI={minW}
    Xg2   g2   g2_b  vdd gnd inv_cell WI={2*minW}

    Xg3_b g3_b a3 b3 vdd gnd nand2 WI={minW}
    Xg3   g3   g3_b  vdd gnd inv_cell WI={minW}

    * STAGE 2: 2-Bit Group P/G (Driven by p0_or..p3_or)
    Xp01_b p01_b p1_or p0_or vdd gnd nand2 WI={minW}
    Xp01   p01   p01_b       vdd gnd inv_cell WI={2*minW}

    Xg01_b g01_b p1_or g0 g1 vdd gnd aoi21 WI={minW}
    Xg01   g01   g01_b       vdd gnd inv_cell WI={2*minW}

    Xp23_b p23_b p3_or p2_or vdd gnd nand2 WI={minW}
    Xp23   p23   p23_b       vdd gnd inv_cell WI={minW}

    Xg23_b g23_b p3_or g2 g3 vdd gnd aoi21 WI={minW}
    Xg23   g23   g23_b       vdd gnd inv_cell WI={minW}

    * STAGE 3: Parallel Carry Generation (Driven by OR-based group signals)
    Xc1_b c1_b c0 p0_or g0 vdd gnd aoi21 WI={minW}
    Xc1   c1   c1_b        vdd gnd inv_cell WI={minW}

    Xc2_b c2_b c0 p01 g01 vdd gnd aoi21 WI={minW}
    Xc2   c2   c2_b       vdd gnd inv_cell WI={2*minW}

    Xc3_b c3_b g2 p2_or g01 c0 p01 vdd gnd carry_gate WI={minW}
    Xc3   c3   c3_b                vdd gnd inv_skew

    Xc4_b c4_b g23 p23 g01 c0 p01 vdd gnd carry_gate WI={minW}
    Xc4   c4   c4_b               vdd gnd inv_skew

    * STAGE 4: Dual-XOR Sum Generation (Xp1..Xp3 at 2X to halve pass-transistor pull-up R)
    Xp0 p0_xor a0 b0     vdd gnd xor2 WN={minW} WP={3*minW}
    Xs0 s0     p0_xor c0 vdd gnd xor2 WN={minW} WP={3*minW}

    Xp1 p1_xor a1 b1     vdd gnd xor2 WN={minW} WP={3*minW}
    Xs1 s1     p1_xor c1 vdd gnd xor2 WN={minW} WP={3*minW}

    Xp2 p2_xor a2 b2     vdd gnd xor2 WN={minW} WP={3*minW}
    Xs2 s2     p2_xor c2 vdd gnd xor2 WN={minW} WP={3*minW}

    Xp3 p3_xor a3 b3     vdd gnd xor2 WN={minW} WP={3*minW}
    Xs3 s3     p3_xor c3 vdd gnd xor2 WN={minW} WP={3*minW}

.ends cla_4bit
