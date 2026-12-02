# ==============================================================================
# Cell 8: xor2  OUT = A XOR B (Tutorial-Standard 6T Pass-Transistor + 2X Inv)
# Sizing: Mp_inv=40L, Mn_inv=20L, Mp_tg/pass=30L, Mn_tg/pass=10L, L=2L
# Standard Cell Pitch: X = 0..58, GND Rail Y = 1..7, VDD Rail Y = 127..133
# ==============================================================================
cellname rename (UNNAMED) xor2
box 0 0 0 0

# 1. N-Well & Power Rails with Well/Substrate Taps
box 0 54 58 135;   paint nwell
box 0 127 58 133;  paint metal1
box 3 128 7 132;   paint nsc
box 0 1 58 7;      paint metal1
box 3 2 7 6;       paint psc

# 2. Active Diffusions (Xinv: 40L/20L; TG + Pass Pair: 30L/10L)
box 7 61 21 101;   paint pdiff
box 7 12 21 32;    paint ndiff
box 26 61 50 91;   paint pdiff
box 26 12 50 22;   paint ndiff

# 3. Vertical Polysilicon Gates (L = 2L)
box 12 9 14 114;   paint poly
box 32 58 34 114;  paint poly
box 32 9 34 36;    paint poly
box 42 9 44 103;   paint poly

# 4. Tutorial-Standard Single Diffusion Contacts (4L x 4L, >= 4L clear of M2 vias)
box 7 79 11 83;    paint pdcontact
box 16 79 20 83;   paint pdcontact
box 7 20 11 24;    paint ndcontact
box 16 20 20 24;   paint ndcontact

box 26 74 30 78;   paint pdcontact
box 36 74 40 78;   paint pdcontact
box 46 74 50 78;   paint pdcontact

box 26 15 30 19;   paint ndcontact
box 36 15 40 19;   paint ndcontact
box 46 15 50 19;   paint ndcontact

# 5. Power Connections (VDD & GND)
box 7 79 11 106;   paint metal1
box 3 102 11 106;  paint metal1
box 3 102 7 127;   paint metal1
box 7 6 11 24;     paint metal1

# 6. Internal Net 'a_bar' (Mp_inv drain, Mn_inv drain, Gate 2b, & Mn_pass source)
box 16 20 20 83;   paint metal1
box 30 32 34 36;   paint polycontact
box 16 32 34 36;   paint metal1
box 16 41 50 45;   paint metal1
box 46 15 50 45;   paint metal1

# 7. Input Net 'a' (Pin 'a' on left -> Gate 1, Gate 2a, & Mp_pass source)
box 9 49 13 53;    paint polycontact
box 0 49 13 53;    paint metal1
box 12 110 16 114; paint polycontact
box 32 110 36 114; paint polycontact
box 46 74 50 114;  paint metal1
box 12 110 50 114; paint metal1

# 8. Input Net 'b' (Metal2 column x=25..30 -> Mn_tg, Mp_tg, & Gate 3)
box 25 15 30 28;   paint metal1
box 25 23 30 28;   paint m2contact
box 25 65 30 78;   paint metal1
box 25 65 30 70;   paint m2contact
box 25 23 30 70;   paint metal2
box 0 57 30 62;    paint metal2
box 2 57 7 62;     paint m2contact
box 0 57 7 62;     paint metal1

box 38 99 42 103;  paint polycontact
box 25 65 29 103;  paint metal1
box 25 99 42 103;  paint metal1

# 9. Output Net 'out' (Metal2 column x=36..41 -> 6L clear of 'b')
box 36 15 41 28;   paint metal1
box 36 23 41 28;   paint m2contact
box 36 65 41 78;   paint metal1
box 36 65 41 70;   paint m2contact
box 36 23 41 70;   paint metal2
box 36 51 55 56;   paint metal2
box 50 51 55 56;   paint m2contact
box 50 51 58 56;   paint metal1

# 10. Pin Labels on Metal1
box 29 130 29 130; label vdd
box 29 4 29 4;     label gnd
box 2 51 2 51;     label a
box 2 59 2 59;     label b
box 56 53 56 53;   label out

box 0 0 58 135
view
drc check
drc catchup
save xor2.mag
