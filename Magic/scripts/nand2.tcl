# Cell 4: nand2 (Wp = 20L, Wn = 20L, L = 2L) | Pitch: X = 0..36, Y = 0..135
cellname rename (UNNAMED) nand2
box 0 0 0 0

box 0 54 36 135
paint nwell

box 0 127 36 133
paint metal1
box 3 128 7 132
paint nsc

box 0 1 36 7
paint metal1
box 3 2 7 6
paint psc

# Active diffusions (Ls=5L, L=2L, middle=6L, L=2L, Ld=5L -> x=8..28)
box 8 60 28 80
paint pdiff
box 8 12 28 32
paint ndiff

# Poly gates (a: x=13..15, b: x=21..23 -> 6L spacing >= 4L rule)
box 13 9 15 83
paint poly
box 21 9 23 83
paint poly

# PMOS contacts: Left=VDD, Middle=OUT, Right=VDD
box 8 68 12 72
paint pdcontact
box 16 68 20 72
paint pdcontact
box 24 68 28 72
paint pdcontact

# NMOS contacts: Left=OUT, Middle=uncontacted (n1), Right=GND
box 8 20 12 24
paint ndcontact
box 24 20 28 24
paint ndcontact

# Power connections
box 8 68 12 127
paint metal1
box 24 68 28 127
paint metal1
box 24 6 28 24
paint metal1

# Gate polycontacts & input pins (a from left, b from right)
box 9 46 13 50
paint polycontact
box 0 46 13 50
paint metal1

box 23 53 27 57
paint polycontact
box 23 53 36 57
paint metal1

# Output net (ties PMOS middle drain to NMOS left drain and exits right)
box 16 37 20 72
paint metal1
box 8 20 12 41
paint metal1
box 8 37 36 41
paint metal1

# Pin labels
box 18 130 18 130
label vdd
box 18 4 18 4
label gnd
box 2 48 2 48
label a
box 34 55 34 55
label b
box 34 39 34 39
label out

box 0 0 36 135
view
drc check
drc catchup
save nand2.mag
