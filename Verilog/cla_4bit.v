`timescale 1ns / 1ps
//==============================================================================
// Module 1: 4-bit CLA Combinational Core (Behavioural Description per Fig 1(ii))
//==============================================================================
module cla_4bit_core (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output reg  [3:0] sum,
    output reg        cout
);
    // Internal Propagate (P), Generate (G), and Carry (C) signals
    reg [3:0] p, g;
    reg [4:0] c;

    // 1. Behavioural Block: Propagate & Generate (P/G) Unit
    always @(*) begin
        p = a ^ b;   // p_i = a_i XOR b_i
        g = a & b;   // g_i = a_i AND b_i
    end

    // 2. Behavioural Block: Carry Look-Ahead (CLA) Generator
    // Expanded explicitly in terms of p_i, g_i, and c_0 (cin)
    always @(*) begin
        c[0] = cin;
        c[1] = g[0] | (p[0] & c[0]);
        c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c[0]);
        c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c[0]);
        c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) 
                    | (p[3] & p[2] & p[1] & p[0] & c[0]);
        cout = c[4];
    end

    // 3. Behavioural Block: Sum Block
    always @(*) begin
        sum = p ^ c[3:0]; // S_i = p_i XOR c_i
    end
endmodule

//==============================================================================
// Module 2: Synchronous 4-bit CLA Top-Level with Input/Output DFFs (Fig 1(i))
//==============================================================================
module cla_4bit_sync_top (
    input  wire       clk,
    input  wire       rst,
    input  wire [3:0] a_in,
    input  wire [3:0] b_in,
    input  wire       cin_in,
    output reg  [3:0] sum_out,
    output reg        cout_out
);
    // Input D-Flip-Flop Registers
    reg  [3:0] a_reg, b_reg;
    reg        cin_reg;

    // Combinational outputs from CLA Core
    wire [3:0] sum_comb;
    wire       cout_comb;

    // Input Stage DFFs (Available before rising edge of CLK)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            a_reg   <= 4'b0000;
            b_reg   <= 4'b0000;
            cin_reg <= 1'b0;
        end else begin
            a_reg   <= a_in;
            b_reg   <= b_in;
            cin_reg <= cin_in;
        end
    end

    // Instantiate 4-bit CLA Combinational Core
    cla_4bit_core u_cla_4bit (
        .a    (a_reg),
        .b    (b_reg),
        .cin  (cin_reg),
        .sum  (sum_comb),
        .cout (cout_comb)
    );

    // Output Stage DFFs (Captured at next rising edge of CLK)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_out  <= 4'b0000;
            cout_out <= 1'b0;
        end else begin
            sum_out  <= sum_comb;
            cout_out <= cout_comb;
        end
    end
endmodule