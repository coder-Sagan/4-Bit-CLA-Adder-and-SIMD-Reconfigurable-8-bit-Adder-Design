`timescale 1ns / 1ps

module tb_cla_4bit;
    reg        clk;
    reg        rst;
    reg  [3:0] a;
    reg  [3:0] b;
    reg        cin;

    // Combinational outputs
    wire [3:0] sum_comb;
    wire       cout_comb;

    // Registered (Synchronous Fig 1(i)) outputs
    wire [3:0] sum_sync;
    wire       cout_sync;

    // Instantiate Combinational Core
    cla_4bit_core u_core (
        .a(a), .b(b), .cin(cin),
        .sum(sum_comb), .cout(cout_comb)
    );

    // Instantiate Synchronous Registered Top-Level
    cla_4bit_sync_top u_sync (
        .clk(clk), .rst(rst),
        .a_in(a), .b_in(b), .cin_in(cin),
        .sum_out(sum_sync), .cout_out(cout_sync)
    );

    // 100 MHz Clock (T_clk = 10 ns)
    initial clk = 0;
    always #5 clk = ~clk;

    // Task to apply test vector aligned before rising clock edge (per Fig 1(iii))
    task apply_vector(
        input [3:0] t_a,
        input [3:0] t_b,
        input       t_cin,
        input [4:0] expected,
        input [8*32:1] test_name
    );
    begin
        @(negedge clk); // Setup inputs well before rising edge of clk
        a   = t_a;
        b   = t_b;
        cin = t_cin;
        #1; // Check combinational output immediately
        if ({cout_comb, sum_comb} !== expected)
            $display("[FAIL-COMB] %0s: A=%b B=%b Cin=%b | Got=%b_%b, Exp=%b_%b",
                     test_name, a, b, cin, cout_comb, sum_comb, expected[4], expected[3:0]);
        else
            $display("[PASS-COMB] %0s: A=%b B=%b Cin=%b -> Cout=%b Sum=%b",
                     test_name, a, b, cin, cout_comb, sum_comb);

        @(posedge clk); // Rising edge 1: Input DFFs capture A, B, Cin
        @(posedge clk); // Rising edge 2: Output DFFs capture Sum, Cout (Fig 1(iii))
        #1;
        if ({cout_sync, sum_sync} !== expected)
            $display("[FAIL-SYNC] %0s: Sync Got=%b_%b, Exp=%b_%b",
                     test_name, cout_sync, sum_sync, expected[4], expected[3:0]);
    end
    endtask

    initial begin
        $dumpfile("cla_4bit_sim.vcd");
        $dumpvars(0, tb_cla_4bit);

        rst = 1; a = 0; b = 0; cin = 0;
        #15 rst = 0;

        $display("================ 4-BIT CLA VERIFICATION ================");
        apply_vector(4'b0000, 4'b0000, 1'b0, 5'b0_0000, "TV1_All_Zero");
        apply_vector(4'b1111, 4'b0000, 1'b0, 5'b0_1111, "TV2_CritPath_Setup");
        apply_vector(4'b1111, 4'b0000, 1'b1, 5'b1_0000, "TV3_CritPath_Trigger");
        apply_vector(4'b0101, 4'b1010, 1'b0, 5'b0_1111, "TV4_Alt_Propagate");
        apply_vector(4'b0101, 4'b0101, 1'b0, 5'b0_1010, "TV5_Internal_Generate");
        apply_vector(4'b1111, 4'b1111, 1'b1, 5'b1_1111, "TV6_Max_Overflow");
        apply_vector(4'b1001, 4'b0111, 1'b0, 5'b1_0000, "TV7_9_Plus_7");
        $display("================ ALL TESTS COMPLETED ===================");
        #20 $finish;
    end
endmodule