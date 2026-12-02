* High-Speed 11-Transistor Positive-Edge TSPC D-Flip-Flop Subcircuit
* Course Project VLSI Design (180nm CMOS, VDD = 1.8V, LAMBDA = 0.09u)

.subckt tspc_dff q d clk vdd_node gnd_node
    .param WN1    = {6*LAMBDA}
    .param WP1    = {20*LAMBDA}
    .param WP_pre = {6*LAMBDA}
    .param WN2_c  = {10*LAMBDA}
    .param WN2_x  = {12*LAMBDA}
    .param WN3    = {8*LAMBDA}
    .param WP3    = {16*LAMBDA}
    .param WN4    = {10*LAMBDA}
    .param WP4    = {20*LAMBDA}

    * STAGE 1: Input Sampling Stage
    Mp1 x1 d   vdd_node vdd_node CMOSP W={WP1} L={2*LAMBDA}
    + AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
    Mp2 x  clk x1       vdd_node CMOSP W={WP1} L={2*LAMBDA}
    + AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
    Mn1 x  d   gnd_node gnd_node CMOSN W={WN1} L={2*LAMBDA}
    + AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}

    * STAGE 2: Precharge & Evaluation Stage
    Mp3 y  clk vdd_node vdd_node CMOSP W={WP_pre} L={2*LAMBDA}
    + AS={5*WP_pre*LAMBDA} PS={10*LAMBDA+2*WP_pre} AD={5*WP_pre*LAMBDA} PD={10*LAMBDA+2*WP_pre}
    Mn2 y  clk y1       gnd_node CMOSN W={WN2_c} L={2*LAMBDA}
    + AS={5*WN2_c*LAMBDA} PS={10*LAMBDA+2*WN2_c} AD={5*WN2_c*LAMBDA} PD={10*LAMBDA+2*WN2_c}
    Mn3 y1 x   gnd_node gnd_node CMOSN W={WN2_x} L={2*LAMBDA}
    + AS={5*WN2_x*LAMBDA} PS={10*LAMBDA+2*WN2_x} AD={5*WN2_x*LAMBDA} PD={10*LAMBDA+2*WN2_x}

    * STAGE 3: Slave Latch Stage
    Mp4 q_bar y   vdd_node vdd_node CMOSP W={WP3} L={2*LAMBDA}
    + AS={5*WP3*LAMBDA} PS={10*LAMBDA+2*WP3} AD={5*WP3*LAMBDA} PD={10*LAMBDA+2*WP3}
    Mn4 q_bar clk z1       gnd_node CMOSN W={WN3} L={2*LAMBDA}
    + AS={5*WN3*LAMBDA} PS={10*LAMBDA+2*WN3} AD={5*WN3*LAMBDA} PD={10*LAMBDA+2*WN3}
    Mn5 z1    y   gnd_node gnd_node CMOSN W={WN3} L={2*LAMBDA}
    + AS={5*WN3*LAMBDA} PS={10*LAMBDA+2*WN3} AD={5*WN3*LAMBDA} PD={10*LAMBDA+2*WN3}

    * STAGE 4: 1X Output Restoring Inverter (20L/10L)
    Mp5 q q_bar vdd_node vdd_node CMOSP W={WP4} L={2*LAMBDA}
    + AS={5*WP4*LAMBDA} PS={10*LAMBDA+2*WP4} AD={5*WP4*LAMBDA} PD={10*LAMBDA+2*WP4}
    Mn6 q q_bar gnd_node gnd_node CMOSN W={WN4} L={2*LAMBDA}
    + AS={5*WN4*LAMBDA} PS={10*LAMBDA+2*WN4} AD={5*WN4*LAMBDA} PD={10*LAMBDA+2*WN4}
.ends tspc_dff
