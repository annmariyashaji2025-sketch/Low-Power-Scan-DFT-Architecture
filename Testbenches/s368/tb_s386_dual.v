`timescale 1ns/1ps

module tb_s386_dual;
    reg clk;
    reg rst_n;
    reg scan_in;
    reg scan_en;
    reg seg_sel;
    reg scan_test_en;
    reg v0, v1, v2, v3, v4, v5, v6;

    wire scan_out;
    wire v13_D_6, v13_D_7, v13_D_8, v13_D_9, v13_D_10, v13_D_11, v13_D_12;

    // Instantiate DUT
    s386_dual_corr dut (
        .clk(clk),
        .rst_n(rst_n),
        .scan_in(scan_in),
        .scan_en(scan_en),
        .seg_sel(seg_sel),
        .scan_test_en(scan_test_en),
        .scan_out(scan_out),
        .v0(v0), .v1(v1), .v2(v2), .v3(v3), .v4(v4), .v5(v5), .v6(v6),
        .v13_D_6(v13_D_6), .v13_D_7(v13_D_7), .v13_D_8(v13_D_8),
        .v13_D_9(v13_D_9), .v13_D_10(v13_D_10), .v13_D_11(v13_D_11), .v13_D_12(v13_D_12)
    );

    // 50 MHz Clock (20 ns Period: 10 ns High / 10 ns Low)
    always #10 clk = ~clk;

    // Target 6-bit vector: [FF5, FF4, FF3, FF2, FF1, FF0] = 6'b101011
    // Seg 1 gets: FF5=1, FF4=0, FF3=1
    // Seg 0 gets: FF2=0, FF1=1, FF0=1
    reg [5:0] target_vector = 6'b101010;

    initial begin
        $dumpfile("s386_dual_staged.vcd");
        $dumpvars(0, tb_s386_dual);

        clk          = 1'b0;
        rst_n        = 1'b0;
        scan_in      = 1'b0;
        scan_en      = 1'b0;
        seg_sel      = 1'b0;
        scan_test_en = 1'b0; // 0 ensures hardware ICG gating operates during simulation!
        {v0, v1, v2, v3, v4, v5, v6} = 7'b0000000;

        // Reset
        #25;
        @(negedge clk);
        rst_n = 1'b1;

        // ====================================================================
        // STAGED SHIFTING SEQUENCE (TOTAL 9 CYCLES)
        // ====================================================================
        @(negedge clk);
        scan_en = 1'b1; // Enter Shift Mode

        // --------------------------------------------------------------------
        // Phase 1: Shift vector across Seg 0 and into Seg 1 (6 CLOCK CYCLES)
        // seg_sel = 1 -> BOTH gclk_seg0 and gclk_seg1 are ACTIVE
        // --------------------------------------------------------------------
        seg_sel = 1'b1;

        // Cycle 1: push target_vector[5] (destined for FF5)
        scan_in = target_vector[5]; @(negedge clk);

        // Cycle 2: push target_vector[4] (destined for FF4)
        scan_in = target_vector[4]; @(negedge clk);

        // Cycle 3: push target_vector[3] (destined for FF3)
        scan_in = target_vector[3]; @(negedge clk);

        // Cycles 4 to 6: Ripple the 3 bits across Segment 0 so they reach FF3, FF4, FF5
        scan_in = 1'b0; @(negedge clk); // Cycle 4
        scan_in = 1'b0; @(negedge clk); // Cycle 5
        scan_in = 1'b0; @(negedge clk); // Cycle 6
        // At the end of Cycle 6: Segment 1 (FF3..FF5) is fully loaded!

        // --------------------------------------------------------------------
        // Phase 2: Shift vector into Segment 0 (3 CLOCK CYCLES)
        // seg_sel = 0 -> gclk_seg1 is GATED OFF (FROZEN). Only gclk_seg0 toggles.
        // --------------------------------------------------------------------
        seg_sel = 1'b0;

        // Cycle 7: push target_vector[2] (destined for FF2)
        scan_in = target_vector[2]; @(negedge clk);

        // Cycle 8: push target_vector[1] (destined for FF1)
        scan_in = target_vector[1]; @(negedge clk);

        // Cycle 9: push target_vector[0] (destined for FF0)
        scan_in = target_vector[0]; @(negedge clk);

        // ====================================================================
        // Functional Capture (1 Cycle)
        // Both segments toggle to capture combinational next-state
        // ====================================================================
        scan_en = 1'b0;
        {v0, v1, v2, v3, v4, v5, v6} = 7'b1010101;
        @(negedge clk);

        #40;
        $dumpflush;
        $finish;
    end
endmodule
