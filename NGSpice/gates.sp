*4-Bit CLA Standard Cell Library

.param LAMBDA = 0.09u
.param minW = {10*LAMBDA}

*Syntax for mosfet: M_name Drain Gate Source Bulk Model_Name W L AS AD PS PD

*Paramater in each static cmos subckt is equivlent inverter nmos width WI

*1.Inverter(INV)
*Default size: Min Inverter (8-lambda PMOS,4-lambda NMOS)

.subckt inv_cell out in vdd_node gnd_node WI={minW}
    .param WN={WI}
    .param WP={2*WI}
    M1 out in gnd_node gnd_node CMOSN W={WN} L={2*LAMBDA} 
    + AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
    M2 out in vdd_node vdd_node CMOSP W={WP} L={2*LAMBDA} 
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
.ends inv_cell

*2. Two-Input NAND (NAND2)
.subckt nand2 out a b vdd_node gnd_node WI={minW}
    .param WN={2*WI}
    .param WP={2*WI}
    $ PUN
    Mp1 out a vdd_node vdd_node CMOSP W={WP} L={2*LAMBDA} 
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
    Mp2 out b vdd_node vdd_node CMOSP W={WP} L={2*LAMBDA} 
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
    $ PDN
    Mn1 out a n1 gnd_node CMOSN W={WN} L={2*LAMBDA} 
    + AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
    Mn2 n1 b gnd_node gnd_node CMOSN W={WN} L={2*LAMBDA} 
    + AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
.ends nand2

*3. Two-Input 6T Pass-Transistor XOR (XOR2)
.subckt xor2 out a b vdd_node gnd_node WN={minW} WP={3*minW}
    $ Internal Inverter (Generates a_bar)
    Xinv a_bar a vdd_node gnd_node inv_cell WI={2*WN}

    $ Transmission Gate (Passes b to out when a = 0)
    Mp_tg out a b vdd_node CMOSP W={WP} L={2*LAMBDA}
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
    Mn_tg out a_bar b gnd_node CMOSN W={WN} L={2*LAMBDA}
    + AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}

    $ Pass Transistors (Drives out when a = 1)
    Mp_pass out b a vdd_node CMOSP W={WP} L={2*LAMBDA}
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
    Mn_pass out b a_bar gnd_node CMOSN W={WN} L={2*LAMBDA}
    + AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
.ends xor2

*7. Pull-Down Skewed Inverter for Stage-3 Carry Buffers (C0: 1->0)
.subckt inv_skew out in vdd_node gnd_node WN={24*LAMBDA} WP={30*LAMBDA}
    M1 out in gnd_node gnd_node CMOSN W={WN} L={2*LAMBDA}
    + AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
    M2 out in vdd_node vdd_node CMOSP W={WP} L={2*LAMBDA}
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*WP*LAMBDA}
.ends inv_skew

*4. Two-Input NOR (NOR2)
.subckt nor2 out a b vdd_node gnd_node WI={minW}
    .param WN={WI}
    .param WP={4*WI}
    * PUN (2 PMOS in series)
    Mp1 p1 a vdd_node vdd_node CMOSP W={WP} L={2*LAMBDA}
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
    Mp2 out b p1 vdd_node CMOSP W={WP} L={2*LAMBDA}
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
    * PDN (2 NMOS in parallel)
    Mn1 out a gnd_node gnd_node CMOSN W={WN} L={2*LAMBDA}
    + AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
    Mn2 out b gnd_node gnd_node CMOSN W={WN} L={2*LAMBDA}
    + AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
.ends nor2

*5. AOI21 Gate  OUT = NOT((A AND B) OR C)
.subckt aoi21 out a b c vdd_node gnd_node WI={minW}
    .param WNa={2*WI}
    .param WNc={WI}
    .param WP={4*WI}
    $ PUN
    Mp1 out c p1 vdd_node CMOSP W={WP} L={2*LAMBDA}
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
    Mp2 p1 a vdd_node vdd_node CMOSP W={WP} L={2*LAMBDA}
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
    Mp3 p1 b vdd_node vdd_node CMOSP W={WP} L={2*LAMBDA}
    + AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}

    $ NMOS Pull-down Network:
    Mn1 out a n1 gnd_node CMOSN W={WNa} L={2*LAMBDA}
    + AS={5*WNa*LAMBDA} PS={10*LAMBDA+2*WNa} AD={5*WNa*LAMBDA} PD={10*LAMBDA+2*WNa}
    Mn2 n1 b gnd_node gnd_node CMOSN W={WNa} L={2*LAMBDA}
    + AS={5*WNa*LAMBDA} PS={10*LAMBDA+2*WNa} AD={5*WNa*LAMBDA} PD={10*LAMBDA+2*WNa}
    Mn3 out c gnd_node gnd_node CMOSN W={WNc} L={2*LAMBDA}
    + AS={5*WNc*LAMBDA} PS={10*LAMBDA+2*WNc} AD={5*WNc*LAMBDA} PD={10*LAMBDA+2*WNc}
.ends aoi21

*6. Complex Carry Gate OUT = NOT(A +B*(C+D*E))
.subckt carry_gate out a b c d e vdd_node gnd_node WI={minW}
    .param WNa={WI}
    .param WNb={3*WI}
    .param WNc={1.5*WI}
    .param WPa={6*WI}
    .param WPb={3*WI}

    $ PUN
    MpA out a p1 vdd_node CMOSP W={WPa} L={2*LAMBDA}
    + AS={5*WPa*LAMBDA} PS={10*LAMBDA+2*WPa} AD={5*WPa*LAMBDA} PD={10*LAMBDA+2*WPa}
    MpB p1 b vdd_node vdd_node CMOSP W={WPb} L={2*LAMBDA}
    + AS={5*WPb*LAMBDA} PS={10*LAMBDA+2*WPb} AD={5*WPb*LAMBDA} PD={10*LAMBDA+2*WPb}
    MpC p1 c p2 vdd_node CMOSP W={WPa} L={2*LAMBDA}
    + AS={5*WPa*LAMBDA} PS={10*LAMBDA+2*WPa} AD={5*WPa*LAMBDA} PD={10*LAMBDA+2*WPa}
    MpD p2 d vdd_node vdd_node CMOSP W={WPa} L={2*LAMBDA}
    + AS={5*WPa*LAMBDA} PS={10*LAMBDA+2*WPa} AD={5*WPa*LAMBDA} PD={10*LAMBDA+2*WPa}
    MpE p2 e vdd_node vdd_node CMOSP W={WPa} L={2*LAMBDA}
    + AS={5*WPa*LAMBDA} PS={10*LAMBDA+2*WPa} AD={5*WPa*LAMBDA} PD={10*LAMBDA+2*WPa}

    $ PDN
    MnA out a gnd_node gnd_node CMOSN W={WNa} L={2*LAMBDA}
    + AS={5*WNa*LAMBDA} PS={10*LAMBDA+2*WNa} AD={5*WNa*LAMBDA} PD={10*LAMBDA+2*WNa}
    MnB out b n1 gnd_node CMOSN W={WNb} L={2*LAMBDA}
    + AS={5*WNb*LAMBDA} PS={10*LAMBDA+2*WNb} AD={5*WNb*LAMBDA} PD={10*LAMBDA+2*WNb}
    MnC n1 c gnd_node gnd_node CMOSN W={WNc} L={2*LAMBDA}
    + AS={5*WNc*LAMBDA} PS={10*LAMBDA+2*WNc} AD={5*WNc*LAMBDA} PD={10*LAMBDA+2*WNc}
    MnD n1 d n2 gnd_node CMOSN W={WNb} L={2*LAMBDA}
    + AS={5*WNb*LAMBDA} PS={10*LAMBDA+2*WNb} AD={5*WNb*LAMBDA} PD={10*LAMBDA+2*WNb}
    MnE n2 e gnd_node gnd_node CMOSN W={WNb} L={2*LAMBDA}
    + AS={5*WNb*LAMBDA} PS={10*LAMBDA+2*WNb} AD={5*WNb*LAMBDA} PD={10*LAMBDA+2*WNb}
.ends carry_gate
