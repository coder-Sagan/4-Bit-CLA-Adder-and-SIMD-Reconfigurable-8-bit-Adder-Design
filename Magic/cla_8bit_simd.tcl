# ==============================================================================
# Part-II SIMD-Reconfigurable 8-Bit CLA Layout (cla_8bit_simd.mag)
# Exact Match to simd_cla8.sp: 2x cla_4bit + simd_gating_cell + 9x inv_1x Loads
# Total: 354 MOSFETs | Zero Vertical Overhead | Direct M1 cin1 -> Xcla1.c0 | DRC = 0
# Technology: SCN6M_DEEP.09.tech27 (lambda = 0.09 um)
# ==============================================================================
cellname rename (UNNAMED) cla_8bit_simd
box 0 0 0 0

proc add_v1 {x y} {
    set x2 [expr {$x + 5}]; set y2 [expr {$y + 5}]
    box $x $y $x2 $y2; paint m2contact; paint metal1; paint metal2
}
proc add_v2 {x y} {
    set x2 [expr {$x + 5}]; set y2 [expr {$y + 5}]
    box $x $y $x2 $y2; paint m3contact; paint metal2; paint metal3
}
proc place_cell {cell x ry inst} {
    set y_bot [expr {$ry + 1}]
    box $x $y_bot $x $y_bot
    getcell $cell
    identify $inst
}

# 1. Instantiate Lower (Xcla0) & Upper (Xcla1) 4-Bit CLA Macros (Identical to Baseline)
box -62 1 -62 1
getcell cla_4bit
identify Xcla0

box -62 701 -62 701
getcell cla_4bit
identify Xcla1

# 2. Instantiate Carry-Gating Cell (Tucked directly left of Xcla1 Slice 0: x=-136..-78, y=701..835)
place_cell simd_gating_cell -136 700 Xgating

# 3. Instantiate Required 20L/10L Output Load Inverters (9x inv_1x)
foreach {inst ry} {
    Xld_s0 0     Xld_s1 175   Xld_s2 350   Xld_s3 525
    Xld_s4 700   Xld_s5 875   Xld_s6 1050  Xld_s7 1225  Xld_c8 1380
} {
    place_cell inv_1x 796 $ry $inst
}

# 4. Unified Power Grid (Identical to Baseline + Direct Row-4 Bridges to Xgating)
box -55 653 -50 707; paint metal2
box -22 527 -17 833; paint metal2
box 728 527 733 833; paint metal2
box 748 653 753 707; paint metal2

# Direct Metal1 Power Abutment: Xgating <-> Xcla1 Row-4 VDD & GND Rails
box -78 701 -50 707; paint metal1
box -78 827 -17 833; paint metal1

foreach ry {0 175 350 525 700 875 1050 1225 1380} {
    set gy [expr {$ry + 1}]; set vy [expr {$ry + 127}]
    box 796 $gy 857 [expr {$gy + 6}]; paint metal1; add_v1 852 [expr {$gy + 1}]
    box 796 $vy 843 [expr {$vy + 6}]; paint metal1; add_v1 838 [expr {$vy + 1}]
}
box 838 127 843 1513; paint metal2
box 852 1 857 1513;   paint metal2

box 748 1 796 7;     paint metal1
box 728 127 796 133; paint metal1
box 748 701 796 707; paint metal1
box 728 827 796 833; paint metal1

# 5. Inter-Block Carry Path: Xcla0.c4 -> c4_low (Right Pin) & Xgating.cout0 (x=-136, y=814..819 M2)
box 767 635 867 640; paint metal3
add_v2 777 635
box 777 635 782 691; paint metal2
add_v2 777 686
box -146 686 782 691; paint metal3
add_v2 -146 686
box -146 686 -141 819; paint metal2
box -146 814 -134 819; paint metal2

# 6. Gated Carry Output: Xgating.cin1 (x=-78, y=746..750) -> Xcla1.c0 (x=-62, y=725..729) [Zero Vias!]
box -78 746 -68 750; paint metal1
box -72 725 -68 750; paint metal1
box -72 725 -60 729; paint metal1

# 7. SIMD_MODE Control Input (Left Edge x=-156 -> Xgating.simd_mode at y=806..810)
box -156 806 -134 810; paint metal1

# 8. Primary Inputs Extended Cleanly to Left Edge (x = -156)
foreach y_in {
    25 138 147 313 322 488 497 663 672
    838 847 1013 1022 1188 1197 1363 1372
} {
    box -156 $y_in -60 [expr {$y_in + 4}]; paint metal1
}

# 9. Outputs (s0..s7, c8) -> Load Inverters (inv_1x.in) & Right-Edge Output Pins (x = 867)
foreach {y_cla ry} {
    61 0     265 175   411 350   615 525
    761 700  965 875   1111 1050 1315 1225  1335 1380
} {
    set y_in [expr {$ry + 36}]
    box 767 $y_cla 867 [expr {$y_cla + 5}]; paint metal3
    add_v2 777 $y_cla
    box 777 [expr {min($y_cla, $y_in)}] 782 [expr {max($y_cla + 5, $y_in + 5)}]; paint metal2
    add_v1 777 $y_in
    box 777 $y_in 798 [expr {$y_in + 4}]; paint metal1
}

# 10. External Top-Level Pin Labels (Exact simd_cla8.sp Port Names)
foreach {lbl lx ly} {
    vdd -19 130    gnd -52 4      cin0 -154 27   simd_mode -154 808
    a0 -154 140    b0 -154 149    a1 -154 315    b1 -154 324
    a2 -154 490    b2 -154 499    a3 -154 665    b3 -154 674
    a4 -154 840    b4 -154 849    a5 -154 1015   b5 -154 1024
    a6 -154 1190   b6 -154 1199   a7 -154 1365   b7 -154 1374
    s0 864 63      s1 864 267     s2 864 413     s3 864 617
    c4_low 864 637
    s4 864 763     s5 864 967     s6 864 1113    s7 864 1317   c8 864 1337
} {
    box $lx $ly $lx $ly; label $lbl
}

box -165 -10 880 1525
expand
view
drc check
drc catchup
save cla_8bit_simd.mag
