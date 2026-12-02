# Cell 3: inv_skew (Wp = 30L, Wn = 24L, L = 2L) | Pitch: X = 0..24, Y = 0..135
cellname rename (UNNAMED) inv_skew
box 0 0 0 0

box 0 54 24 135
paint nwell

box 0 127 24 133
paint metal1
box 3 128 7 132
paint nsc

box 0 1 24 7
paint metal1
box 3 2 7 6
paint psc

box 6 60 18 90
paint pdiff
box 6 12 18 36
paint ndiff
box 11 9 13 93
paint poly

box 6 73 10 77
paint pdcontact
box 14 73 18 77
paint pdcontact
box 6 22 10 26
paint ndcontact
box 14 22 18 26
paint ndcontact

box 6 73 10 127
paint metal1
box 6 6 10 26
paint metal1
box 14 22 18 77
paint metal1

box 7 46 11 50
paint polycontact
box 0 46 11 50
paint metal1
box 14 46 24 50
paint metal1

box 12 130 12 130
label vdd
box 12 4 12 4
label gnd
box 2 48 2 48
label in
box 22 48 22 48
label out

box 0 0 24 135
view
drc check
drc catchup
save inv_skew.mag
