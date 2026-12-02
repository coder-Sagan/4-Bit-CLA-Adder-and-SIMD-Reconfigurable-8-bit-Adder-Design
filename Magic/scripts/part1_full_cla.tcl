# ==============================================================================
# Part-I Complete Pipelined 4-Bit CLA Layout (part1_full_cla.mag)
# Exact Match to Figure 1(i) & part1_full_cla.sp (328 MOSFETs) | DRC = 0
# Pitch-Matched 175L Bit-Slices | Technology: SCN6M_DEEP.09.tech27 (lambda=90nm)
# ==============================================================================
cellname rename (UNNAMED) part1_full_cla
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

# 1. Input Register Bank (9x tspc_dff: Symmetric 2x4 Bit-Slices + Cin Row)
place_cell tspc_dff -195 -155 Xdff_cin

foreach {i ry} {0 0  1 175  2 350  3 525} {
    place_cell tspc_dff -345 $ry Xdff_b$i
    place_cell tspc_dff -195 $ry Xdff_a$i
}

# 2. 4-Bit CLA Core Macro (llx = -62, lly = 1 -> spans x = -62..769, y = 1..695)
box -62 1 -62 1
getcell cla_4bit
identify Xcla

# 3. Output Register Bank (5x tspc_dff) & Required 20L/10L Load Inverters (5x inv_1x)
foreach {inst_dff inst_ld ry} {
    Xdff_s0 Xload_s0   0
    Xdff_s1 Xload_s1   175
    Xdff_s2 Xload_s2   350
    Xdff_s3 Xload_s3   525
    Xdff_c4 Xload_cout 680
} {
    place_cell tspc_dff 795 $ry $inst_dff
    place_cell inv_1x   924 $ry $inst_ld
}

# 4. Unified Power Grid (Metal1 Row Rails + Metal2 Vertical Trunks)
foreach ry {-155 0 175 350 525} {
    set gy [expr {$ry + 1}]; set vy [expr {$ry + 127}]
    box -385 $gy -80 [expr {$gy + 6}]; paint metal1; add_v1 -385 [expr {$gy + 1}]
    box -371 $vy -80 [expr {$vy + 6}]; paint metal1; add_v1 -371 [expr {$vy + 1}]
}
foreach ry {0 175 350 525 680} {
    set gy [expr {$ry + 1}]; set vy [expr {$ry + 127}]
    box 795 $gy 979 [expr {$gy + 6}]; paint metal1; add_v1 974 [expr {$gy + 1}]
    box 795 $vy 965 [expr {$vy + 6}]; paint metal1; add_v1 960 [expr {$vy + 1}]
}

box -385 -154 -380 658; paint metal2
box -371 -28 -366 658;  paint metal2
box 960 127 965 813;    paint metal2
box 974 1 979 813;      paint metal2

# Direct Row-0 Metal1 bridges tying Left & Right VDD/GND into Xcla's internal power grid
box -80 1 -50 7;     paint metal1
box -80 127 -17 133; paint metal1
box 748 1 795 7;     paint metal1
box 728 127 795 133; paint metal1

# 5. Global Low-Skew Clock Tree (clk on Left Edge -> all 14 DFFs)
box -362 -175 -357 644; paint metal2
foreach ry {0 175 350 525} {
    box -362 [expr {$ry + 114}] -342 [expr {$ry + 119}]; paint metal2
}
box -212 -175 -207 644; paint metal2
foreach ry {-155 0 175 350 525} {
    box -212 [expr {$ry + 114}] -192 [expr {$ry + 119}]; paint metal2
}
box 786 -175 791 799; paint metal2
foreach ry {0 175 350 525 680} {
    box 786 [expr {$ry + 114}] 798 [expr {$ry + 119}]; paint metal2
}
add_v2 -362 -175; add_v2 -212 -175; add_v2 786 -175
box -395 -175 791 -170; paint metal3

# 6. Primary Inputs (cin, b0..b3, a0..a3 from Left Edge -> Input DFF d Pins)
foreach ry {0 175 350 525} {
    box -353 [expr {$ry + 49}] -343 [expr {$ry + 53}]; paint metal1
    add_v1 -353 [expr {$ry + 49}]
    box -353 [expr {$ry + 49}] -348 [expr {$ry + 63}]; paint metal2
    add_v2 -353 [expr {$ry + 58}]
    box -395 [expr {$ry + 58}] -348 [expr {$ry + 63}]; paint metal3
}
foreach ry {-155 0 175 350 525} {
    box -203 [expr {$ry + 49}] -193 [expr {$ry + 53}]; paint metal1
    add_v1 -203 [expr {$ry + 49}]
    box -203 [expr {$ry + 49}] -198 [expr {$ry + 72}]; paint metal2
    add_v2 -203 [expr {$ry + 67}]
    box -395 [expr {$ry + 67}] -198 [expr {$ry + 72}]; paint metal3
}

# 7. Registered Inputs (c0_reg, a0_reg..a3_reg, b0_reg..b3_reg -> Xcla Left Pins)
foreach {ry y_cla} {-155 25  0 138  175 313  350 488  525 663} {
    box -82 [expr {$ry + 51}] -72 [expr {$ry + 55}]; paint metal1
    add_v1 -77 [expr {$ry + 51}]
    box -77 [expr {$ry + 51}] -72 [expr {$y_cla + 5}]; paint metal2
    add_v1 -77 $y_cla
    box -77 $y_cla -60 [expr {$y_cla + 4}]; paint metal1
}
foreach {ry y_cla} {0 147  175 322  350 497  525 672} {
    set y_fly [expr {$ry + 82}]
    box -232 [expr {$ry + 51}] -222 [expr {$ry + 55}]; paint metal1
    add_v1 -227 [expr {$ry + 51}]
    box -227 [expr {$ry + 51}] -222 [expr {$y_fly + 5}]; paint metal2
    add_v2 -227 $y_fly
    box -227 $y_fly -63 [expr {$y_fly + 5}]; paint metal3
    add_v2 -68 $y_fly
    box -68 $y_fly -63 [expr {$y_cla + 5}]; paint metal2
    add_v1 -68 $y_cla
    box -68 $y_cla -56 [expr {$y_cla + 5}]; paint metal1
}

# 8. Xcla Combinational Outputs (s0_comb..s3_comb, c4_comb -> Output DFF d Pins)
foreach {y_cla ry} {61 0  265 175  411 350  615 525  635 680} {
    set yd [expr {$ry + 49}]
    box 767 $y_cla 782 [expr {$y_cla + 5}]; paint metal3
    add_v2 777 $y_cla
    box 777 [expr {min($y_cla, $yd)}] 782 [expr {max($y_cla + 5, $yd + 5)}]; paint metal2
    add_v1 777 $yd
    box 777 $yd 797 [expr {$yd + 4}]; paint metal1
}

# 9. Registered Outputs (sum0..3, cout) -> Load Inverters & Right-Edge Output Pins
foreach ry {0 175 350 525 680} {
    box 908 [expr {$ry + 51}] 918 [expr {$ry + 55}]; paint metal1
    add_v1 913 [expr {$ry + 51}]
    box 913 [expr {$ry + 36}] 918 [expr {$ry + 65}]; paint metal2
    add_v1 913 [expr {$ry + 36}]
    box 913 [expr {$ry + 36}] 926 [expr {$ry + 40}]; paint metal1
    add_v2 913 [expr {$ry + 60}]
    box 913 [expr {$ry + 60}] 989 [expr {$ry + 65}]; paint metal3

    box 946 [expr {$ry + 36}] 954 [expr {$ry + 40}]; paint metal1
    add_v1 949 [expr {$ry + 36}]
    box 949 [expr {$ry + 36}] 954 [expr {$ry + 50}]; paint metal2
    add_v2 949 [expr {$ry + 45}]
    box 949 [expr {$ry + 45}] 989 [expr {$ry + 50}]; paint metal3
}

# 10. External Top-Level Pin Labels (Exact part1_full_cla.sp names)
foreach {lbl lx ly} {
    vdd -368 130   gnd -382 4     clk -392 -173
    cin -392 -86   b0 -392 60     b1 -392 235    b2 -392 410    b3 -392 585
    a0 -392 69     a1 -392 244    a2 -392 419    a3 -392 594
    sum0 986 62    sum1 986 237   sum2 986 412   sum3 986 587   cout 986 742
    sum0_ld 986 47 sum1_ld 986 222 sum2_ld 986 397 sum3_ld 986 572 cout_ld 986 727
} {
    box $lx $ly $lx $ly; label $lbl
}

box -405 -185 1000 825
expand
view
drc check
drc catchup
save part1_full_cla.mag
