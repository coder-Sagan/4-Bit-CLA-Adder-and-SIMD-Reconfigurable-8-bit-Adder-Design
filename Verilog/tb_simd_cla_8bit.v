`timescale 1ns / 1ps

module tb_simd_cla_8bit;
    reg  [7:0] a, b;
    reg        cin, simd_mode;
    wire [7:0] sum;
    wire       cout_low, cout_high;

    // Instantiate 8-bit SIMD CLA Core
    simd_cla_8bit_core u_dut (
        .a         (a),
        .b         (b),
        .cin       (cin),
        .simd_mode (simd_mode),
        .sum       (sum),
        .cout_low  (cout_low),
        .cout_high (cout_high)
    );

    task check_simd(
        input       t_mode,
        input [7:0] t_a,
        input [7:0] t_b,
        input       t_cin,
        input [7:0] exp_sum,
        input       exp_clow,
        input       exp_chigh,
        input [8*36:1] label
    );
    begin
        simd_mode = t_mode;
        a         = t_a;
        b         = t_b;
        cin       = t_cin;
        #10;
        if (sum !== exp_sum || cout_low !== exp_clow || cout_high !== exp_chigh) begin
            $display("[FAIL] %0s | Mode=%b A=%h B=%h Cin=%b | Got Sum=%h (C_hi=%b, C_lo=%b) | Exp Sum=%h (C_hi=%b, C_lo=%b)",
                     label, simd_mode, a, b, cin, sum, cout_high, cout_low, exp_sum, exp_chigh, exp_clow);
        end else begin
            $display("[PASS] %0s | Mode=%b A=%h B=%h Cin=%b -> Sum=%h (S_hi=%h, S_lo=%h) C_hi=%b C_lo=%b",
                     label, simd_mode, a, b, cin, sum, sum[7:4], sum[3:0], cout_high, cout_low);
        end
    end
    endtask

    initial begin
        $dumpfile("simd_cla_8bit_sim.vcd");
        $dumpvars(0, tb_simd_cla_8bit);

        $display("================ 8-BIT SIMD CLA VERIFICATION ================");
        // 1. Boundary Carry Pass (Mode 0) vs Kill (Mode 1)
        check_simd(1'b0, 8'h0F, 8'h01, 1'b0, 8'h10, 1'b1, 1'b0, "SIMD1_Mode0_Carry_Pass");
        check_simd(1'b1, 8'h0F, 8'h01, 1'b0, 8'h00, 1'b1, 1'b0, "SIMD2_Mode1_Carry_Killed");

        // 2. Worst-case 8-bit critical path (A=FF, B=00, Cin=0->1) in Mode 0 vs Mode 1
        check_simd(1'b0, 8'hFF, 8'h00, 1'b0, 8'hFF, 1'b0, 1'b0, "SIMD3_Mode0_CritPath_Setup");
        check_simd(1'b0, 8'hFF, 8'h00, 1'b1, 8'h00, 1'b1, 1'b1, "SIMD4_Mode0_CritPath_Full8b");
        check_simd(1'b1, 8'hFF, 8'h00, 1'b1, 8'hF0, 1'b1, 1'b0, "SIMD5_Mode1_CritPath_Gated");

        // 3. Multi-bit Arithmetic & Dynamic Mode Toggling (0x39 + 0x48)
        check_simd(1'b0, 8'h39, 8'h48, 1'b0, 8'h81, 1'b1, 1'b0, "SIMD6_Mode0_8bit_39_plus_48");
        check_simd(1'b1, 8'h39, 8'h48, 1'b0, 8'h71, 1'b1, 1'b0, "SIMD7_Mode1_Dual4b_39_plus_48");

        // 4. Maximum Stress Test (FF + FF + 1)
        check_simd(1'b0, 8'hFF, 8'hFF, 1'b1, 8'hFF, 1'b1, 1'b1, "SIMD8a_Mode0_Max_FF_FF_1");
        check_simd(1'b1, 8'hFF, 8'hFF, 1'b1, 8'hEF, 1'b1, 1'b1, "SIMD8b_Mode1_Max_FF_FF_1");
        // $display("=============================================================");
        #10 $finish;
    end
endmodule