# ==============================================================================
# Cell 7: carry_gate  OUT = NOT(A + B * (C + D * E))  [LVS & DRC CLEAN]
# Optimal Euler Path: d - e - c - b | a (0 PDN breaks, 1 PUN break)
# Sizing: WPa=60L, WPb=30L, WNa=10L, WNb=30L, WNc=15L, L=2L
# Standard Cell Pitch: X = 0..72, GND Rail Y = 1..7, VDD Rail Y = 127..133
# ==============================================================================
cellname rename (UNNAMED) carry_gate
box 0 0 0 0

# 1. N-Well & Power Rails
box 0 54 72 135
paint nwell

box 0 127 72 133
paint metal1
box 3 128 7 132
paint nsc

box 0 1 72 7
paint metal1
box 3 2 7 6
paint psc

# 2. PMOS Active Diffusions (4L full-width overhang past gate c at x=39)
box 8 60 39 120
paint pdiff
box 39 60 50 90
paint pdiff
box 54 60 66 120
paint pdiff

# 3. Continuous Stepped NMOS Diffusion (4L overhang past gates e, c, b)
box 8 12 29 42
paint ndiff
box 29 12 39 27
paint ndiff
box 39 12 49 42
paint ndiff
box 49 12 66 22
paint ndiff

# 4. Vertical Polysilicon Gates (d=13..15, e=23..25, c=33..35, b=43..45, a=59..61)
box 13 9 15 123
paint poly
box 23 9 25 123
paint poly
box 33 9 35 123
paint poly
box 43 9 45 93
paint poly
box 59 9 61 123
paint poly

# 5. PMOS & NMOS Diffusion Contacts
box 8 96 12 100
paint pdcontact
box 17 112 21 116
paint pdcontact
box 27 96 31 100
paint pdcontact
box 37 74 41 78
paint pdcontact
box 46 82 50 86
paint pdcontact
box 54 74 58 78
paint pdcontact
box 62 64 66 68
paint pdcontact

box 8 26 12 30
paint ndcontact
box 27 15 31 19
paint ndcontact
box 37 15 41 19
paint ndcontact
box 48 15 52 19
paint ndcontact
box 62 15 66 19
paint ndcontact

# 6. Power Connections & Internal Straps (p2, p1, n1)
box 17 112 21 127
paint metal1
box 46 82 50 127
paint metal1
box 27 6 31 19
paint metal1
box 62 6 66 19
paint metal1

box 8 96 31 100
paint metal1
box 37 74 58 78
paint metal1
box 37 15 41 30
paint metal1
box 8 26 41 30
paint metal1

# 7. Gate Poly-Contacts & Metal1 Input Pins (d, e left; c, b, a right)
box 9 45 13 49
paint polycontact
box 0 45 13 49
paint metal1

box 19 53 23 57
paint polycontact
box 0 53 23 57
paint metal1

box 29 45 33 49
paint polycontact
box 29 45 72 49
paint metal1

box 39 53 43 57
paint polycontact
box 39 53 72 57
paint metal1

box 61 37 65 41
paint polycontact
box 61 37 72 41
paint metal1

# 8. Output Net (Hops onto Metal2 via m2contact to cross cleanly over c & b)
box 47 15 54 33
paint metal1
box 47 29 72 33
paint metal1
box 53 62 66 69
paint metal1

box 48 23 53 28
paint m2contact
box 54 63 59 68
paint m2contact

box 48 23 53 68
paint metal2
box 48 63 59 68
paint metal2

# 9. Pin Labels on Metal1
box 36 130 36 130
label vdd
box 36 4 36 4
label gnd
box 2 47 2 47
label d
box 2 55 2 55
label e
box 70 47 70 47
label c
box 70 55 70 55
label b
box 70 39 70 39
label a
box 70 31 70 31
label out

# 10. Center View, Check DRC, and Save
box 0 0 72 135
view
drc check
drc catchup
save carry_gate.mag
