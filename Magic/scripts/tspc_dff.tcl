# ==============================================================================
# Cell 9: tspc_dff — Exact 1-to-1 Match to dff.sp (11T Positive-Edge TSPC DFF)
# Sizing: WP1=20L, WN1=6L, WP_pre=6L, WN2_x=12L, WN2_c=10L,
#         WP3=16L, WN3=8L, WP4=20L, WN4=10L, L=2L
# Standard Cell Pitch: X = 0..115, GND Rail Y = 1..7, VDD Rail Y = 127..133
# ==============================================================================
cellname rename (UNNAMED) tspc_dff
box 0 0 0 0

# 1. N-Well
box 0 54 115 135
paint nwell

# 2. Power Rails & Well/Substrate Taps
box 0 127 115 133; paint metal1
box 3 128 7 132;   paint nsc
box 0 1 115 7;     paint metal1
box 3 2 7 6;       paint psc

# 3. Active Diffusions (Exact dff.sp widths & series ordering)
# Stage 1: Mp1, Mp2 (WP1=20L) & Mn1 (WN1=6L)
box 10 61 30 81; paint pdiff
box 10 12 23 18; paint ndiff

# Stage 2: Mp3 (WP_pre=6L), bottom Mn3 (WN2_x=12L, x) & top Mn2 (WN2_c=10L, clk)
box 45 61 57 67; paint pdiff
box 36 12 47 24; paint ndiff
box 47 12 61 22; paint ndiff

# Stage 3: Mp4 (WP3=16L) & Mn4, Mn5 (WN3=8L)
box 67 61 79 77; paint pdiff
box 67 12 87 20; paint ndiff

# Stage 4: Mp5 (WP4=20L) & Mn6 (WN4=10L)
box 93 61 108 81; paint pdiff
box 93 12 108 22; paint ndiff

# 4. Vertical Polysilicon Gates (L = 2L, straight strips — no extra tabs)
box 15 9 17 84;   paint poly
box 23 58 25 109; paint poly
box 41 9 43 55;   paint poly
box 50 9 52 109;  paint poly
box 72 9 74 80;   paint poly
box 80 9 82 109;  paint poly
box 98 9 100 84;  paint poly

# 5. Diffusion Contacts (4L x 4L)
box 10 69 14 73; paint pdcontact
box 26 69 30 73; paint pdcontact
box 10 13 14 17; paint ndcontact
box 19 13 23 17; paint ndcontact

box 45 62 49 66; paint pdcontact
box 53 62 57 66; paint pdcontact
box 36 15 40 19; paint ndcontact
box 57 16 61 20; paint ndcontact

box 67 67 71 71; paint pdcontact
box 75 67 79 71; paint pdcontact
box 67 14 71 18; paint ndcontact
box 83 14 87 18; paint ndcontact

box 93 69 97 73;   paint pdcontact
box 104 69 108 73; paint pdcontact
box 93 15 97 19;   paint ndcontact
box 104 15 108 19; paint ndcontact

# 6. Power Connections (VDD & GND)
box 10 69 14 127; paint metal1
box 44 62 49 66;  paint metal1
box 44 62 48 127; paint metal1
box 67 67 71 127; paint metal1
box 93 69 97 127; paint metal1

box 10 6 14 17; paint metal1
box 36 6 40 19; paint metal1
box 67 6 71 18; paint metal1
box 93 6 97 19; paint metal1

# 7. Input Pin 'd'
box 12 49 16 53; paint polycontact
box 0 49 16 53;  paint metal1

# 8. Internal Net 'x1'/'x'
box 19 13 23 55; paint metal1
box 39 51 43 55; paint polycontact
box 19 51 43 55; paint metal1
box 26 51 30 73; paint metal1

# 9. Internal Net 'y'
box 57 16 61 66; paint metal1
box 53 62 61 66; paint metal1
box 70 43 74 47; paint polycontact
box 57 43 74 47; paint metal1

# 10. Internal Net 'q_bar'
box 75 51 79 71;  paint metal1
box 83 14 87 55;  paint metal1
box 96 51 100 55; paint polycontact
box 75 51 100 55; paint metal1

# 11. Output Pin 'q'
box 104 15 108 73; paint metal1
box 104 51 115 55; paint metal1

# 12. Global Clock Bus 'clk'
box 0 114 6 119;   paint metal1
box 1 114 6 119;   paint m2contact
box 1 114 84 119;  paint metal2
box 22 105 26 109; paint polycontact
box 22 105 27 119; paint metal1
box 22 114 27 119; paint m2contact
box 51 105 55 109; paint polycontact
box 51 105 56 119; paint metal1
box 51 114 56 119; paint m2contact
box 79 105 83 109; paint polycontact
box 79 105 84 119; paint metal1
box 79 114 84 119; paint m2contact

# 13. Pin Labels
box 57 130 57 130; label vdd
box 57 4 57 4;     label gnd
box 2 51 2 51;     label d
box 2 116 2 116;   label clk
box 113 53 113 53; label q

box 0 0 115 135
view
drc check
drc catchup
save tspc_dff.mag
