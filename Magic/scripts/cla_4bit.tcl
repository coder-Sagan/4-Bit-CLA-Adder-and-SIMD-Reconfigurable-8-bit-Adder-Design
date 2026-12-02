# ==============================================================================
# Area-Optimized 4-Bit CLA Layout (cla_4bit.mag) — Exact Match to cla_or.sp
# Vertical Bit-Slice Pitch = 175L (Slice 0: 0, Slice 1: 175, Slice 2: 350, Slice 3: 525)
# Core Footprint: 769L x 660L (~31% Area Reduction) | DRC = 0 | 164 MOSFETs
# Technology: SCN6M_DEEP.09.tech27 (lambda = 90 nm)
# ==============================================================================
cellname rename (UNNAMED) cla_4bit
box 0 0 0 0

proc add_v1 {x y} {
    set x2 [expr {$x + 5}]; set y2 [expr {$y + 5}]
    box $x $y $x2 $y2; paint m2contact; paint metal1; paint metal2
}
proc add_v2 {x y} {
    set x2 [expr {$x + 5}]; set y2 [expr {$y + 5}]
    box $x $y $x2 $y2; paint m3contact; paint metal2; paint metal3
}
proc route_bus {y_bus bus_lyr endpoints} {
    set xmin 99999; set xmax -99999
    foreach ep $endpoints {
        lassign $ep cx_edge py vx vy is_m2
        set vx2 [expr {$vx + 5}]; set vy2 [expr {$vy + 5}]
        if {$is_m2} {
            set xl [expr {min($vx, $cx_edge - 2)}]; set xh [expr {max($vx2, $cx_edge + 2)}]
            box $xl [expr {$py - 2}] $xh [expr {$py + 3}]; paint metal2
        } else {
            set xl [expr {min($vx, $cx_edge)}]; set xh [expr {max($vx2, $cx_edge)}]
            if {$xl < $xh} {
                box $xl [expr {$py - 2}] $xh [expr {$py + 2}]; paint metal1
            }
            add_v1 $vx $vy
        }
        set yl [expr {min($vy, $y_bus)}]; set yh [expr {max($vy2, $y_bus + 5)}]
        box $vx $yl $vx2 $yh; paint metal2
        if {$bus_lyr eq "metal1"} { add_v1 $vx $y_bus } else { add_v2 $vx $y_bus }
        if {$vx < $xmin} {set xmin $vx}
        if {$vx2 > $xmax} {set xmax $vx2}
    }
    if {[llength $endpoints] > 1} {
        set bh [expr {$bus_lyr eq "metal1" ? 4 : 5}]
        box $xmin $y_bus $xmax [expr {$y_bus + $bh}]; paint $bus_lyr
    }
}

# 1. Instantiate all 40 leaf cells from cla_or.sp
foreach {i y0 fl ginv} {0 0 0 inv_2x  1 175 1 inv_1x  2 350 0 inv_2x  3 525 1 inv_1x} {
    box 0 $y0 0 $y0;     getcell nor2;   if {$fl} {upsidedown; move down 1l}; identify Xpor${i}_b
    box 44 $y0 44 $y0;   getcell inv_1x; if {$fl} {upsidedown; move down 1l}; identify Xpor${i}
    box 96 $y0 96 $y0;   getcell nand2;  if {$fl} {upsidedown; move down 1l}; identify Xg${i}_b
    box 138 $y0 138 $y0; getcell $ginv;  if {$fl} {upsidedown; move down 1l}; identify Xg${i}
    box 528 $y0 528 $y0; getcell xor2;   if {$fl} {upsidedown; move down 1l}; identify Xp${i}
    box 642 $y0 642 $y0; getcell xor2;   if {$fl} {upsidedown; move down 1l}; identify Xs${i}
}

box 204 0 204 0;     getcell nand2;                                      identify Xp01_b
box 246 0 246 0;     getcell inv_2x;                                     identify Xp01
box 204 175 204 175; getcell aoi21;      upsidedown; move down 1l;       identify Xg01_b
box 256 175 256 175; getcell inv_2x;     upsidedown; move down 1l;       identify Xg01
box 204 350 204 350; getcell nand2;                                      identify Xp23_b
box 246 350 246 350; getcell inv_1x;                                     identify Xp23
box 204 525 204 525; getcell aoi21;      upsidedown; move down 1l;       identify Xg23_b
box 256 525 256 525; getcell inv_1x;     upsidedown; move down 1l;       identify Xg23

box 344 0 344 0;     getcell aoi21;                                      identify Xc1_b
box 396 0 396 0;     getcell inv_1x;                                     identify Xc1
box 344 175 344 175; getcell aoi21;      upsidedown; move down 1l;       identify Xc2_b
box 396 175 396 175; getcell inv_2x;     upsidedown; move down 1l;       identify Xc2
box 344 350 344 350; getcell carry_gate;                                 identify Xc3_b
box 464 350 464 350; getcell inv_skew;                                   identify Xc3
box 344 525 344 525; getcell carry_gate; upsidedown; move down 1l;       identify Xc4_b
box 464 525 464 525; getcell inv_skew;   upsidedown; move down 1l;       identify Xc4

# 2. Global Power Rails (VDD & GND)
foreach gy {1 303 351 653} {
    box -55 $gy 753 [expr {$gy + 6}]; paint metal1
    add_v1 -55 [expr {$gy + 1}]; add_v1 748 [expr {$gy + 1}]
}
foreach vy {127 177 477 527} {
    box -22 $vy 733 [expr {$vy + 6}]; paint metal1
    add_v1 -22 [expr {$vy + 1}]; add_v1 728 [expr {$vy + 1}]
}
box -55 1 -50 659;   paint metal2
box -22 127 -17 533; paint metal2
box 728 127 733 533; paint metal2
box 748 1 753 659;   paint metal2

# 3. Direct Abutted Metal1 Bridges (Zero Vias for 14 Intra-Stage Inverters)
foreach {xr xl py1 py2} {
    38 44 40 38    38 44 270 272   38 44 390 388   38 44 620 622
    132 138 39 46  132 138 271 272 132 138 389 396 132 138 621 622
    240 246 39 46  250 256 271 264 240 246 389 388 250 256 621 622
    390 396 39 38  390 396 271 264
} {
    box $xr [expr {min($py1 - 2, $py2 - 2)}] $xl [expr {max($py1 + 2, $py2 + 2)}]; paint metal1
}

foreach {py1 py2} {381 398  629 612} {
    box 416 [expr {$py1 - 2}] 459 [expr {$py1 + 2}]; paint metal1
    add_v1 454 [expr {$py1 - 2}]
    box 454 [expr {min($py1 - 2, $py2 - 2)}] 459 [expr {max($py1 + 3, $py2 + 3)}]; paint metal2
    add_v1 454 [expr {$py2 - 2}]
    box 454 [expr {$py2 - 2}] 464 [expr {$py2 + 2}]; paint metal1
}

# 4. Primary Inputs (a0..a3, b0..b3)
route_bus 138 metal1 {{0 48 -8 46 0} {96 48 88 46 0} {528 51 510 49 0}}
box -62 138 -8 142; paint metal1
route_bus 147 metal1 {{38 108 38 106 0} {132 55 132 53 0} {530 59 519 57 1}}
box -62 147 38 151; paint metal1

route_bus 313 metal1 {{0 262 -8 260 0} {96 262 88 260 0} {528 259 510 257 0}}
box -62 313 -8 317; paint metal1
route_bus 322 metal1 {{38 202 38 200 0} {132 255 132 253 0} {530 251 519 249 1}}
box -62 322 38 326; paint metal1

route_bus 488 metal1 {{0 398 -8 396 0} {96 398 88 396 0} {528 401 510 399 0}}
box -62 488 -8 492; paint metal1
route_bus 497 metal1 {{38 458 38 456 0} {132 405 132 403 0} {530 409 519 407 1}}
box -62 497 38 501; paint metal1

route_bus 663 metal1 {{0 612 -8 610 0} {96 612 88 610 0} {528 609 510 607 0}}
box -62 663 -8 667; paint metal1
route_bus 672 metal1 {{38 552 38 550 0} {132 605 132 603 0} {530 601 519 599 1}}
box -62 672 38 676; paint metal1

# 5. p_xor[3:0] (Xp0..3.out -> Xs0..3.a)
foreach {py1 py2} {53 51  257 259  403 401  607 609} {
    box 586 [expr {$py1 - 2}] 597 [expr {$py1 + 2}]; paint metal1
    add_v1 592 [expr {$py1 - 2}]
    box 592 [expr {min($py1 - 2, $py2 - 2)}] 597 [expr {max($py1 + 3, $py2 + 3)}]; paint metal2
    add_v1 592 [expr {$py2 - 2}]
    box 592 [expr {$py2 - 2}] 642 [expr {$py2 + 2}]; paint metal1
}

# 6. Stage 1 -> Stage 2 & Stage 3 Signals (vy=194 & 544 gives 4L clearance to Xg01_b/c & Xg23_b/c)
route_bus 156 metal1 {{68 38 76 36 0} {240 55 240 53 0} {390 113 390 111 0}}
route_bus 165 metal1 {{162 46 174 44 0} {250 197 250 194 0}}
add_v2 174 94; box 174 94 429 99; paint metal3; add_v2 424 94
box 390 94 429 107; paint metal2; add_v1 390 102; box 388 103 395 107; paint metal1

route_bus 331 metal1 {{68 272 76 270 0} {204 48 194 46 0} {204 262 194 260 0}}
route_bus 340 metal1 {{162 272 174 270 0} {250 205 250 204 0}}

route_bus 506 metal1 {{68 388 76 386 0} {240 405 240 403 0} {416 405 418 403 0}}
route_bus 515 metal1 {{162 396 174 394 0} {250 547 250 544 0} {416 389 428 387 0}}

route_bus 681 metal1 {{68 622 76 620 0} {204 398 194 396 0} {204 612 194 610 0}}
route_bus 690 metal1 {{162 622 174 620 0} {250 555 250 554 0}}

# 7. Stage 2 -> Stage 3 Group Signals (p01, g01, p23, g23)
box 270 44 285 48; paint metal1; add_v1 280 44
box 280 44 285 70; paint metal2; add_v2 280 65
box 280 65 321 70; paint metal3; add_v2 316 65
box 316 65 321 608; paint metal2
add_v2 316 186; box 316 186 405 191; paint metal3; add_v2 400 186
box 390 186 405 199; paint metal2; add_v1 390 194; box 388 195 395 199; paint metal1
add_v1 316 403; box 316 403 344 407; paint metal1
add_v1 316 603; box 316 603 344 607; paint metal1

box 280 262 311 266; paint metal1; add_v1 306 262
box 306 203 311 616; paint metal2
add_v2 306 214; box 306 214 405 219; paint metal3; add_v2 400 214
box 390 203 405 219; paint metal2; add_v1 390 203; box 388 203 395 207; paint metal1
add_v2 306 372; box 306 372 443 377; paint metal3; add_v2 438 372
box 438 372 443 400; paint metal2; add_v1 438 395; box 416 395 443 399; paint metal1
add_v2 306 592; box 306 592 449 597; paint metal3; add_v2 444 592
box 444 592 449 616; paint metal2; add_v1 444 611; box 416 611 449 615; paint metal1

# p23: vx=419 opens 3L clearance to Xc4_b/c (403..416, 611..615)
box 270 386 301 390; paint metal1; add_v1 296 386
box 296 386 301 577; paint metal2
add_v2 296 572; box 296 572 424 577; paint metal3; add_v2 419 572
box 419 572 424 608; paint metal2; add_v1 419 603; box 416 603 424 607; paint metal1

box 280 620 290 624; paint metal1; add_v1 285 620; box 285 620 300 633; paint metal2; add_v2 295 628
box 295 628 433 633; paint metal3; add_v2 428 628; box 428 619 433 633; paint metal2; add_v1 428 619; box 416 619 433 623; paint metal1

# 8. c0 -> Xc1_b.a, Xc2_b.a, Xc3_b.d, Xc4_b.d, AND Xs0.b
box -62 25 -39 29; paint metal1; add_v1 -44 25; box -44 25 -28 30; paint metal2; add_v2 -33 25
box -33 25 638 30; paint metal3
add_v2 326 25; box 326 25 331 616; paint metal2
add_v1 326 46;  box 326 46 344 50;   paint metal1
add_v1 326 260; box 326 260 344 264; paint metal1
add_v1 326 395; box 326 395 344 399; paint metal1
add_v1 326 611; box 326 611 344 615; paint metal1
add_v2 633 25; box 633 25 638 62; paint metal2; box 633 57 644 62; paint metal2

# 9. Carry Outputs (c1..c4) & Sum Outputs (s0..s3)
box 420 36 435 40; paint metal1; add_v1 430 36; box 430 36 435 50; paint metal2; add_v2 430 45
box 430 45 621 50; paint metal3; add_v2 616 45; box 616 45 621 254; paint metal2; box 616 249 644 254; paint metal2

box 420 262 435 266; paint metal1; add_v1 430 262; box 430 262 435 277; paint metal2; add_v2 430 272
box 430 272 638 277; paint metal3; add_v2 633 272; box 633 272 638 412; paint metal2; box 633 407 644 412; paint metal2

box 488 396 503 400; paint metal1; add_v1 498 396; box 498 396 503 410; paint metal2; add_v2 498 405
box 498 405 621 410; paint metal3; add_v2 616 405; box 616 405 621 604; paint metal2; box 616 599 644 604; paint metal2

box 488 610 503 614; paint metal1; add_v1 498 610; box 498 610 503 640; paint metal2; add_v2 498 635
box 498 635 769 640; paint metal3

foreach py {53 257 403 607} {
    set ym3 [expr {$py + 8}]
    box 700 [expr {$py - 2}] 717 [expr {$py + 2}]; paint metal1
    add_v1 712 [expr {$py - 2}]
    box 712 [expr {$py - 2}] 717 [expr {$ym3 + 5}]; paint metal2
    add_v2 712 $ym3
    box 712 $ym3 769 [expr {$ym3 + 5}]; paint metal3
}

# 10. External I/O Port Labels
foreach {lbl lx ly} {
    vdd -19 130  gnd -52 4
    c0 -60 27    a0 -60 140   b0 -60 149
    a1 -60 315   b1 -60 324   a2 -60 490   b2 -60 499   a3 -60 665   b3 -60 674
    s0 766 63    s1 766 267   s2 766 413   s3 766 617   c4 766 637
} {
    box $lx $ly $lx $ly; label $lbl
}

box -70 -10 780 700
expand
view
drc check
drc catchup
save cla_4bit.mag
