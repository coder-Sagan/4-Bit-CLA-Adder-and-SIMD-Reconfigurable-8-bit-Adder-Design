# ==============================================================================
# Part-II Cell: simd_gating_cell  cin1 = cout0 AND (NOT simd_mode)
# Exact Match to simd_cla8.sp: inv_1x (20L/10L) + nand2 (20L/20L) + inv_2x (40L/20L)
# Optimal Euler Path: simd_mode - simd_b - cout0 - cin1_b (0 PUN breaks, 1 PDN break)
# Standard Cell Pitch: X = 0..58, Y = 0..135 | GND Y = 1..7, VDD Y = 127..133 | DRC = 0
# Technology: SCN6M_DEEP.09.tech27 (lambda = 0.09 um)
# ==============================================================================
cellname rename (UNNAMED) simd_gating_cell
box 0 0 0 0

# 1. N-Well & Power Rails with Well/Substrate Taps
box 0 54 58 135
paint nwell

box 0 127 58 133
paint metal1
box 3 128 7 132
paint nsc

box 0 1 58 7
paint metal1
box 3 2 7 6
paint psc

# 2. Continuous Stepped PMOS Diffusion (0 breaks: Mp_ctrl=20L, Mp1=20L, Mp2=20L, Mp_out=40L)
#    5L full-width overhang to left of Gate 4 (x=45 -> step at x=40 >= 4L Mosis #3.4)
box 8 60 40 80
paint pdiff
box 40 60 52 100
paint pdiff

# 3. NMOS Diffusions (1 theoretical-minimum 4L break at x=36..40: Mn_ctrl=10L, Mn2/Mn1/Mn_out=20L)
#    4L full-width overhang to left of Gate 2 (x=21 -> step at x=17; 2L clear of Gate 1 poly #3.5)
box 8 12 17 22
paint ndiff
box 17 12 36 32
paint ndiff
box 40 12 52 32
paint ndiff

# 4. Vertical Polysilicon Gates (L = 2L, >= 6L fet-to-fet spacing Mosis #3.2.a)
#    G1=simd_mode (13..15), G2=simd_b (21..23), G3=cout0 (29..31), G4=cin1_b (45..47)
box 13 9 15 110
paint poly
box 21 9 23 83
paint poly
box 29 9 31 110
paint poly
box 45 9 47 103
paint poly

# 5. PMOS Diffusion Contacts (4L x 4L, >= 1L from gates Mosis #6.4)
box 8 68 12 72
paint pdcontact
box 16 68 20 72
paint pdcontact
box 24 68 28 72
paint pdcontact
box 40 78 44 82
paint pdcontact
box 48 78 52 82
paint pdcontact

# 6. NMOS Diffusion Contacts (internal series node n1 at x=23..29 left uncontacted)
box 8 15 12 19
paint ndcontact
box 16 15 20 19
paint ndcontact
box 32 20 36 24
paint ndcontact
box 40 15 44 19
paint ndcontact
box 48 20 52 24
paint ndcontact

# 7. Power Connections (VDD & GND Straps)
box 16 68 20 127
paint metal1
box 40 78 44 127
paint metal1
box 16 6 20 19
paint metal1
box 40 6 44 19
paint metal1

# 8. Internal Net 'simd_b' (Mp_ctrl/Mn_ctrl drains -> G2 polycontact at x=20..24, 5L clear of G1/G3)
box 8 15 12 72
paint metal1
box 20 46 24 50
paint polycontact
box 8 46 24 50
paint metal1

# 9. Internal Net 'cin1_b' (Mp1/Mp2 drain + Mn1 drain -> G4 polycontact at x=41..45)
box 24 55 28 72
paint metal1
box 24 55 36 59
paint metal1
box 32 20 36 59
paint metal1
box 41 46 45 50
paint polycontact
box 32 46 45 50
paint metal1

# 10. Input Pin 'simd_mode' (G1 polycontact at x=9..13, exits left on Metal1 at y=106..110)
box 9 106 13 110
paint polycontact
box 0 106 13 110
paint metal1

# 11. Input Pin 'cout0' (G3 polycontact -> Metal2 bridge over VDD strap -> left pin y=114..119)
box 28 106 32 110
paint polycontact
box 28 106 33 119
paint metal1
box 28 114 33 119
paint m2contact
box 0 114 33 119
paint metal2
box 1 114 6 119
paint m2contact
box 0 114 6 119
paint metal1

# 12. Output Pin 'cin1' (Mp_out/Mn_out drains -> exits right on Metal1 at y=46..50)
box 48 20 52 82
paint metal1
box 48 46 58 50
paint metal1

# 13. Pin Labels on Metal1
box 29 130 29 130
label vdd
box 29 4 29 4
label gnd
box 2 108 2 108
label simd_mode
box 2 116 2 116
label cout0
box 56 48 56 48
label cin1

box 0 0 58 135
view
drc check
drc catchup
save simd_gating_cell.mag
