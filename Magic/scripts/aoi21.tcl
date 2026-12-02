# ==============================================================================
# Cell 6: aoi21  OUT = NOT((A * B) + C)  [LVS & DRC CLEAN]
# Euler Path: a - b - c (0 diffusion breaks, uncontacted internal node n1)
# Sizing: WP = 40L (Mp1..3), WNa = 20L (Mn1..2), WNc = 10L (Mn3), L = 2L
# Standard Cell Pitch: X = 0..46, GND Rail Y = 1..7, VDD Rail Y = 127..133
# ==============================================================================
cellname rename (UNNAMED) aoi21
box 0 0 0 0

box 0 54 46 135
paint nwell

box 0 127 46 133
paint metal1
box 3 128 7 132
paint nsc

box 0 1 46 7
paint metal1
box 3 2 7 6
paint psc

box 8 60 36 100
paint pdiff
box 8 12 28 32
paint ndiff
box 28 12 36 22
paint ndiff

# Poly gates (b & c extend above pdiff so their M1 pins never cross out)
box 13 9 15 103
paint poly
box 21 9 23 115
paint poly
box 29 9 31 107
paint poly

# Diffusion contacts (includes both p1 contacts so Mp2 & Mp3 share p1)
box 8 66 12 70
paint pdcontact
box 16 78 20 82
paint pdcontact
box 24 66 28 70
paint pdcontact
box 32 78 36 82
paint pdcontact

box 8 20 12 24
paint ndcontact
box 24 15 28 19
paint ndcontact
box 32 15 36 19
paint ndcontact

# Power connections & p1 internal strap
box 16 78 20 127
paint metal1
box 24 6 28 19
paint metal1
box 8 66 28 70
paint metal1

# Input pins (a exits left; b and c exit right above y=100)
box 9 46 13 50
paint polycontact
box 0 46 13 50
paint metal1

box 23 111 27 115
paint polycontact
box 23 111 46 115
paint metal1

box 31 103 35 107
paint polycontact
box 31 103 46 107
paint metal1

# Output net (stays below y=82, completely clear of b and c)
box 8 20 12 41
paint metal1
box 8 37 46 41
paint metal1
box 32 15 36 82
paint metal1

# Pin labels
box 23 130 23 130
label vdd
box 23 4 23 4
label gnd
box 2 48 2 48
label a
box 44 113 44 113
label b
box 44 105 44 105
label c
box 44 39 44 39
label out

box 0 0 46 135
view
drc check
drc catchup
save aoi21.mag
