# Cell 1: inv_1x (Wp = 20L, Wn = 10L, L = 2L)
# Standard Cell Pitch: X = 0..24, GND Rail Y = 1..7, VDD Rail Y = 127..133

cellname rename (UNNAMED) inv_1x
box 0 0 0 0

#N-Well
box 0 54 24 135
paint nwell

#Power Rails(Metal1) & Well/Substrate Taps(nsc, psc)
box 0 127 24 133
paint metal1
box 3 128 7 132
paint nsc

box 0 1 24 7
paint metal1
box 3 2 7 6
paint psc

#PMOS Active Diffusion
box 6 60 18 80
paint pdiff

#NMOS Active Diffusion
box 6 12 18 22
paint ndiff

#Polysilicon Gate
box 11 9 13 83
paint poly

#Source & Drain Contacts
box 6 68 10 72
paint pdcontact
box 14 68 18 72
paint pdcontact

box 6 15 10 19
paint ndcontact
box 14 15 18 19
paint ndcontact

#Metal1 Source-to-Rail & Drain-to-Drain Connections
box 6 68 10 127
paint metal1
box 6 6 10 19
paint metal1
box 14 15 18 72
paint metal1

#Gate Poly-Contact & Input / Output Metal1 Pins
box 7 36 11 40
paint polycontact
box 0 36 11 40
paint metal1
box 14 36 24 40
paint metal1

#Pin Labels on Metal1
box 12 130 12 130
label vdd
box 12 4 12 4
label gnd
box 2 38 2 38
label in
box 22 38 22 38
label out

#Center View, Check DRC, and Save
box 0 0 24 135
view
drc check
drc catchup
save inv_1x.mag
