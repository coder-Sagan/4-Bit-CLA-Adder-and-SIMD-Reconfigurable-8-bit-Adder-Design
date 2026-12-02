cat << 'EOF' > simd_gating_cell.tcl
# Part-II Circuit 1: Carry-Gating Cell (cin1 = cout0 & ~simd_mode)
# Leaf cells: inv_1x (24x135) + nand2 (36x135) + inv_1x (24x135)

# 1. Place leaf cells aligned to y=1..7 (gnd) and y=127..133 (vdd)
box 0 0 0 0
getcell inv_1x
identify Xinv_ctrl

box 44 0 44 0
getcell nand2
identify Xnand

box 98 0 98 0
getcell inv_1x
identify Xinv_out

# 2. Unify N-Well and Power Rails across all 3 cells
box -4 54 126 135
paint nwell

box -4 127 126 133
paint metal1

box -4 1 126 7
paint metal1

# 3. Route Input: simd_mode -> Xinv_ctrl/in (x=0..7, y=36..40) on metal1
box -4 36 4 40
paint metal1

# 4. Route Internal Net: simd_b (Xinv_ctrl/out -> Xnand/b) on upper metal2
box 20 36 24 40
paint metal1
paint m2contact
paint metal2

box 20 36 24 65
paint metal2
box 20 61 80 65
paint metal2
box 76 53 80 65
paint metal2

box 76 53 80 57
paint metal1
paint m2contact
paint metal2

# 5. Route Input: cout0 -> Xnand/a (x=44..53, y=46..50) on lower metal2
box -4 20 48 24
paint metal2
box 44 20 48 50
paint metal2

box 44 46 48 50
paint metal1
paint m2contact
paint metal2

# 6. Route Internal Net: cin1_b (Xnand/out -> Xinv_out/in) on metal1
box 76 37 102 41
paint metal1

# 7. Route Output: cin1 from Xinv_out/out (x=112..122, y=36..40) on metal1
box 118 36 126 40
paint metal1

# 8. Place Root Labels (valid compass directions) and Promote to Ports
box -4 36 0 40
label simd_mode w metal1
port simd_mode make 1

box -4 20 0 24
label cout0 w metal2
port cout0 make 2

box 122 36 126 40
label cin1 e metal1
port cin1 make 3

box 48 127 52 133
label vdd n metal1
port vdd make 4

box 48 1 52 7
label gnd s metal1
port gnd make 5

port check

# 9. Save, DRC Check, and Post-Layout Extraction
save simd_gating_cell
drc check
drc catchup
drc count
extract all
ext2spice cthresh 0
ext2spice subcircuit top on
ext2spice
quit -noprompt
EOF
