`timescale 1ns/1ps

module tb_s1423_dual4seg;

    // Clock and Reset
    reg clk;
    reg rst_n;

    // Scan Controls
    reg scan_in;
    reg scan_en;
    reg [1:0]seg_sel;
    reg scan_test_en;

    // 17 Primary Inputs (G0 to G16)
    reg G0,  G1,  G2,  G3,  G4,  G5,  G6,  G7,  G8;
    reg G9,  G10, G11, G12, G13, G14, G15, G16;

    // Scan Out & 5 Primary Outputs
    wire scan_out;
    wire G701BF;
    wire G702;
    wire G726;
    wire G727;
    wire G729;

    // Loop integer for scan shifting
    integer i;

    // ------------------------------------------------------------------------
    // Device Under Test (DUT) Instantiation
    // Note: If testing the low-power/dual-tier variant with seg_sel / scan_test_en,
    // you can hook those up to reg seg_sel and reg scan_test_en as needed.
    // ------------------------------------------------------------------------
    s1423_dual_4seg dut (
        .clk(clk),
        .rst_n(rst_n),
        .scan_in(scan_in),
        .scan_en(scan_en),
        .seg_sel(seg_sel),
	.scan_test_en(scan_test_en),
        .scan_out(scan_out),
        .G0(G0),   .G1(G1),   .G2(G2),   .G3(G3),
        .G4(G4),   .G5(G5),   .G6(G6),   .G7(G7),
        .G8(G8),   .G9(G9),   .G10(G10), .G11(G11),
        .G12(G12), .G13(G13), .G14(G14), .G15(G15),
        .G16(G16),
        .G701BF(G701BF),
        .G702(G702),
        .G726(G726),
        .G727(G727),
        .G729(G729)
    );

    // 50 MHz Clock (20ns Period: #10 high / #10 low)
    always #10 clk = ~clk;
	reg test_vector = 1'b0;
    initial begin
        // --- 1. VCD DUMP DIRECTIVES FOR POWER ANALYSIS ---
        $dumpfile("s1423_dual_4seg.vcd");
        // Level '0' dumps tb_s1423_scan and all internal logic inside 'dut'
        $dumpvars(0, tb_s1423_dual4seg);

        // --- 2. SIGNAL INITIALIZATION ---
        clk   = 1'b0;
        rst_n = 1'b0;

        scan_in    = 1'b0;
        scan_en    = 1'b0;
        seg_sel = 1'b0;
	scan_test_en = 1'b0;// KEEP 0 to allow ICG cells to deactivate clocks!

        // Initialize 17 Primary Inputs with deterministic values
        G0  = 1'b0; G1  = 1'b0; G2  = 1'b0; G3  = 1'b0;
        G4  = 1'b0; G5  = 1'b0; G6  = 1'b0; G7  = 1'b0;
        G8  = 1'b0; G9  = 1'b0; G10 = 1'b0; G11 = 1'b0;
        G12 = 1'b0; G13 = 1'b0; G14 = 1'b0; G15 = 1'b0;
        G16 = 1'b0;

        // --- 3. ASYNCHRONOUS RESET ---
        #25;
	@(negedge clk);
        rst_n = 1'b1;

        // --- 4. FUNCTIONAL CAPTURE SETUP ---
        scan_en = 1'b0;
       @(negedge clk);

        // --- 5. SCAN SHIFTING PHASE ---
        // s1423 has 74 D-type flip-flops in its scan chain
        scan_en = 1'b1;
        seg_sel = 2'd3;

        // Shift in an alternating high-toggle stress pattern (101010...) for all 74 FFs
        for (i = 73; i >= 56; i = i - 1) begin
            scan_in = ~test_vector;
           @(negedge clk);
        end

       
        for (i = 0; i < 56; i = i + 1) begin
            scan_in =  1'b0;
            @(negedge clk);
        end
 seg_sel = 2'd2;

        // Shift in an alternating high-toggle stress pattern (101010...) for all 74 FFs
        for (i = 55; i >= 38; i = i - 1) begin
            scan_in = ~test_vector;
           @(negedge clk);
        end

       
        for (i = 0; i < 38; i = i + 1) begin
            scan_in =  1'b0;
            @(negedge clk);
        end
 


seg_sel = 1'b1;
for (i = 37; i >= 19; i = i - 1) begin
            scan_in = ~test_vector;
           @(negedge clk);
        end
 for (i = 0; i < 19; i = i + 1) begin
            scan_in =  1'b0;
            @(negedge clk);
        end

seg_sel = 1'b0;
for (i = 18; i >= 0; i = i - 1) begin
            scan_in = ~test_vector;
           @(negedge clk);
        end

        // --- 6. FUNCTIONAL CAPTURE CYCLE ---
        // Switch to capture mode to evaluate combinational logic and latch responses
        scan_en = 1'b0;
        // Toggle primary inputs for new test vector capture
        {G0, G1, G2, G3, G4, G5, G6, G7, G8, G9, G10, G11, G12, G13, G14, G15, G16} = 17'b01010101010101010;
        
           @(negedge clk);
      

     
        #40;
        $dumpflush;
        $finish;
    end

endmodule
