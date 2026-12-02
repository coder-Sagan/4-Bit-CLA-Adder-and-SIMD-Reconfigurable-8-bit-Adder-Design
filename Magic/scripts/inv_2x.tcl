# Cell 2: inv_2x (Wp = 40L, Wn = 20L, L = 2L) | Pitch: X = 0..24, Y = 0..135
cellname rename (UNNAMED) inv_2x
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

box 6 60 18 100
paint pdiff
box 6 12 18 32
paint ndiff
box 11 9 13 103
paint poly

box 6 78 10 82
paint pdcontact
box 14 78 18 82
paint pdcontact
box 6 20 10 24
paint ndcontact
box 14 20 18 24
paint ndcontact

box 6 78 10 127
paint metal1
box 6 6 10 24
paint metal1
box 14 20 18 82
paint metal1

box 7 44 11 48
paint polycontact
box 0 44 11 48
paint metal1
box 14 44 24 48
paint metal1

box 12 130 12 130
label vdd
box 12 4 12 4
label gnd
box 2 46 2 46
label in
box 22 46 22 46
label out

box 0 0 24 135
view
drc check
drc catchup
save inv_2x.mag
