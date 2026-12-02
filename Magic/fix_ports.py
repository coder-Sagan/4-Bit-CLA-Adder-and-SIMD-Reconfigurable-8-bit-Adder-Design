s = open("simd_gating_cell.tcl").read()
old = """# 8. Place Port Labels and Promote to Subcircuit Pins
box -4 36 0 40
label simd_mode Free metal1
select area label
port make

box -4 20 0 24
label cout0 Free metal2
select area label
port make

box 122 36 126 40
label cin1 Free metal1
select area label
port make

box 58 128 62 132
label vdd Free metal1
select area label
port make

box 58 2 62 6
label gnd Free metal1
select area label
port make"""

new = """# 8. Place Port Labels and Promote to Deterministic Subcircuit Pins
box -4 38 -4 38
label simd_mode Free metal1
port simd_mode make 1

box -4 22 -4 22
label cout0 Free metal2
port cout0 make 2

box 126 38 126 38
label cin1 Free metal1
port cin1 make 3

box 50 130 50 130
label vdd Free metal1
port vdd make 4

box 50 4 50 4
label gnd Free metal1
port gnd make 5"""

assert old in s, "Block not found"
open("simd_gating_cell.tcl", "w").write(s.replace(old, new))
