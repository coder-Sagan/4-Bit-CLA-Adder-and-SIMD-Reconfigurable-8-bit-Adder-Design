# ==============================================================================
# Cell 10: simd_gating_cell   cin1 = cout0 AND (NOT simd_mode)       [Part-II]
# Matches simd_cla8.sp -> .subckt simd_gating_cell cin1 cout0 simd_mode vdd gnd
#   Xinv_ctrl simd_b simd_mode : inverter        Wp/Wn = 20L/10L   (x =  0..24)
#   Xnand     cin1_b cout0 simd_b : NAND2        Wp = Wn = 20L     (x = 24..60)
#             series stack  gnd -[simd_b]- n1 -[cout0]- cin1_b
#             (late-arriving cout0 on the transistor next to the output node)
#   Xinv_out  cin1 cin1_b : 4X inverter, 2 fingers, Wp = 2x40L, Wn = 2x20L (x = 60..96)
# Pins: simd_mode = metal1, left edge (y 36..40)
#       cout0     = metal2 column x 40..45, reachable from the bottom edge (y 1..116)
#       cin1      = metal1, right edge (y 46..50)
# SCN6M_DEEP rules honoured: poly overhang of gate >= 3, S/D extension >= 4,
#   gate spacing >= 4, m2contact 5x5, nwell overlap of pdiff >= 6, m2 spacing >= 4
# Standard cell pitch: X = 0..96, GND rail Y = 1..7, VDD rail Y = 127..133
# ==============================================================================
cellname rename (UNNAMED) simd_gating_cell
box 0 0 0 0

# 1. N-well, power rails, well/substrate taps
box 0 54 96 135;   paint nwell
box 0 127 96 133;  paint metal1
box 3 128 7 132;   paint nsc
box 56 128 60 132; paint nsc
box 0 1 96 7;      paint metal1
box 3 2 7 6;       paint psc
box 56 2 60 6;     paint psc

# 2. Xinv_ctrl : simd_mode -> simd_b   (inv_1x geometry)
box 6 60 18 80;    paint pdiff
box 6 12 18 22;    paint ndiff
box 11 9 13 83;    paint poly
box 6 68 10 72;    paint pdcontact
box 14 68 18 72;   paint pdcontact
box 6 15 10 19;    paint ndcontact
box 14 15 18 19;   paint ndcontact
box 6 68 10 127;   paint metal1
box 6 6 10 19;     paint metal1
box 7 36 11 40;    paint polycontact
box 0 36 11 40;    paint metal1
box 14 15 18 72;   paint metal1

# 3. Xnand : diffusion x = 32..52, gates simd_b (x 37..39) and cout0 (x 45..47)
box 32 60 52 80;   paint pdiff
box 32 12 52 32;   paint ndiff
box 37 9 39 83;    paint poly
box 45 9 47 109;   paint poly
box 32 68 36 72;   paint pdcontact
box 40 68 44 72;   paint pdcontact
box 48 68 52 72;   paint pdcontact
box 32 20 36 24;   paint ndcontact
box 48 20 52 24;   paint ndcontact
box 32 68 36 127;  paint metal1
box 48 68 52 127;  paint metal1
box 32 6 36 24;    paint metal1

# simd_b : inverter output -> left NAND gate
box 33 46 37 50;   paint polycontact
box 14 46 37 50;   paint metal1

# cout0 : metal2 column (pin) -> 5x5 m2contact -> metal1 -> poly contact on the right NAND gate
box 41 105 45 109; paint polycontact
box 40 105 45 116; paint metal1
box 40 111 45 116; paint m2contact
box 40 1 45 116;   paint metal2

# cin1_b : NAND output (PMOS middle + NMOS right) -> bus -> 4X inverter gates
box 40 37 44 72;   paint metal1
box 48 20 52 41;   paint metal1
box 40 37 73 41;   paint metal1

# 4. Xinv_out : 4X inverter, two fingers sharing the output drain
box 68 60 88 100;  paint pdiff
box 68 12 88 32;   paint ndiff
box 73 9 75 103;   paint poly
box 81 9 83 103;   paint poly
box 73 101 83 103; paint poly
box 68 78 72 82;   paint pdcontact
box 76 78 80 82;   paint pdcontact
box 84 78 88 82;   paint pdcontact
box 68 20 72 24;   paint ndcontact
box 76 20 80 24;   paint ndcontact
box 84 20 88 24;   paint ndcontact
box 68 78 72 127;  paint metal1
box 84 78 88 127;  paint metal1
box 68 6 72 24;    paint metal1
box 84 6 88 24;    paint metal1
box 69 37 73 41;   paint polycontact
box 76 20 80 82;   paint metal1
box 76 46 96 50;   paint metal1

# 5. Pin labels
box 48 130 48 130; label vdd
box 48 4 48 4;     label gnd
box 2 38 2 38;     label simd_mode
box 42 3 42 3;     label cout0
box 94 48 94 48;   label cin1

box 0 0 96 135
view
drc check
drc catchup
save simd_gating_cell.mag
