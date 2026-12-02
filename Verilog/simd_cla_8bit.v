`timescale 1ns / 1ps
//==============================================================================
// Module 3: Behavioural Carry-Gating Cell
// Forces inter-block carry to 0 when SIMD_MODE = 1
//==============================================================================
module carry_gating_cell (
    input  wire c_in_from_cla0,
    input  wire simd_mode,
    output reg  c_out_to_cla1
);
    always @(*) begin
        if (simd_mode == 1'b1)
            c_out_to_cla1 = 1'b0;           // Dual 4-bit Mode: Kill carry
        else
            c_out_to_cla1 = c_in_from_cla0; // 8-bit Mode: Propagate carry
        // Equivalent gate-level logic: c_out_to_cla1 = c_in_from_cla0 & (~simd_mode);
    end
endmodule

//==============================================================================
// Module 4: 8-bit SIMD-Reconfigurable CLA Adder (Combinational Core)
//==============================================================================
module simd_cla_8bit_core (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,
    output wire [7:0] sum,
    output wire       cout_low,   // Lower 4-bit carry-out (valid in Dual 4-bit mode)
    output wire       cout_high   // Upper 4-bit / 8-bit carry-out
);
    wire c_inter_raw;
    wire c_inter_gated;

    assign cout_low = c_inter_raw;

    // Lower 4-bit CLA Instance (CLA0)
    cla_4bit_core CLA0 (
        .a    (a[3:0]),
        .b    (b[3:0]),
        .cin  (cin),
        .sum  (sum[3:0]),
        .cout (c_inter_raw)
    );

    // Carry-Gating Cell between CLA0 and CLA1
    carry_gating_cell u_carry_gate (
        .c_in_from_cla0 (c_inter_raw),
        .simd_mode      (simd_mode),
        .c_out_to_cla1  (c_inter_gated)
    );

    // Upper 4-bit CLA Instance (CLA1)
    cla_4bit_core CLA1 (
        .a    (a[7:4]),
        .b    (b[7:4]),
        .cin  (c_inter_gated),
        .sum  (sum[7:4]),
        .cout (cout_high)
    );
endmodule

//==============================================================================
// Module 5: Synchronous 8-bit SIMD-Reconfigurable CLA Top-Level
//==============================================================================
module simd_cla_8bit_sync_top (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] a_in,
    input  wire [7:0] b_in,
    input  wire       cin_in,
    input  wire       simd_mode_in,
    output reg  [7:0] sum_out,
    output reg        cout_low_out,
    output reg        cout_high_out
);
    reg  [7:0] a_reg, b_reg;
    reg        cin_reg, simd_mode_reg;
    wire [7:0] sum_comb;
    wire       cout_low_comb, cout_high_comb;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            a_reg         <= 8'h00;
            b_reg         <= 8'h00;
            cin_reg       <= 1'b0;
            simd_mode_reg <= 1'b0;
        end else begin
            a_reg         <= a_in;
            b_reg         <= b_in;
            cin_reg       <= cin_in;
            simd_mode_reg <= simd_mode_in;
        end
    end

    simd_cla_8bit_core u_simd_core (
        .a         (a_reg),
        .b         (b_reg),
        .cin       (cin_reg),
        .simd_mode (simd_mode_reg),
        .sum       (sum_comb),
        .cout_low  (cout_low_comb),
        .cout_high (cout_high_comb)
    );

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_out       <= 8'h00;
            cout_low_out  <= 1'b0;
            cout_high_out <= 1'b0;
        end else begin
            sum_out       <= sum_comb;
            cout_low_out  <= cout_low_comb;
            cout_high_out <= cout_high_comb;
        end
    end
endmodule