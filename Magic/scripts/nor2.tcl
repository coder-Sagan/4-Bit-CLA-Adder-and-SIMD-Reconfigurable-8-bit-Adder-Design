# Cell 5: nor2 (Wp = 40L, Wn = 10L, L = 2L) | Pitch: X = 0..38, Y = 0..135
cellname rename (UNNAMED) nor2
box 0 0 0 0

box 0 54 38 135
paint nwell

box 0 127 38 133
paint metal1
box 3 128 7 132
paint nsc

box 0 1 38 7
paint metal1
box 3 2 7 6
paint psc

# Active diffusions (x=8..28)
box 8 60 28 100
paint pdiff
box 8 12 28 22
paint ndiff

# Poly gates (a: x=13..15, b: x=21..23 extended to y=110 for clean upper gate tap)
box 13 9 15 103
paint poly
box 21 9 23 110
paint poly

# PMOS contacts: Left=VDD, Middle=uncontacted (p1), Right=OUT
box 8 78 12 82
paint pdcontact
box 24 78 28 82
paint pdcontact

# NMOS contacts: Left=GND, Middle=OUT, Right=GND
box 8 15 12 19
paint ndcontact
box 16 15 20 19
paint ndcontact
box 24 15 28 19
paint ndcontact

# Power connections
box 8 78 12 127
paint metal1
box 8 6 12 19
paint metal1
box 24 6 28 19
paint metal1

# Gate polycontacts & input pins
box 9 46 13 50
paint polycontact
box 0 46 13 50
paint metal1

box 23 106 27 110
paint polycontact
box 23 106 38 110
paint metal1

# Output net (ties NMOS middle drain to PMOS right drain and exits right)
box 16 15 20 42
paint metal1
box 16 38 38 42
paint metal1
box 24 38 28 82
paint metal1

# Pin labels
box 19 130 19 130
label vdd
box 19 4 19 4
label gnd
box 2 48 2 48
label a
box 36 108 36 108
label b
box 36 40 36 40
label out

box 0 0 38 135
view
drc check
drc catchup
save nor2.mag
