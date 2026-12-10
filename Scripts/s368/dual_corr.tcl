# 1. Setup Environment and TSMC 65nm Library
set_svf "s386_dualnw.svf"
set search_path "/home/synopsys/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplushpbwp_140a ."
set target_library "tcbn65gplushpbwptc.db"
set link_library   "* tcbn65gplushpbwptc.db"

# 2. Read and Link RTL
read_verilog "s386_dual_corr.v"
current_design s386_dual_corr
link
check_design > check_design_dualcrt.rpt

# 3. Timing Constraints (50 MHz Test Clock)
create_clock -name clk -period 20.0 [get_ports clk]
set_load 1.0 [all_outputs]
check_timing > check_timing_dualcrt.rpt

# 4. Standard Synthesis (No insert_dft; scan already present)

compile_ultra

# Preserve the explicitly instantiated ICG cells
#set_dont_touch [get_cells ICG_SEG0] true
#set_dont_touch [get_cells ICG_SEG1] true

# Define generated clocks from the ICG outputs
create_generated_clock -name gclk_seg0 -source [get_ports clk] -master_clock clk [get_pins ICG_SEG0/Q]

create_generated_clock -name gclk_seg1 -source [get_ports clk] -master_clock clk [get_pins ICG_SEG1/Q]

report_clock > clocks_dualcrt.rpt
report_clock -attributes >> clocks_dualcrt.rpt

# Define existing test signals
set_dft_signal -view existing_dft -type ScanClock -timing [list 10 20] -port clk

set_dft_signal -view existing_dft -type Reset -active_state 0 -port rst_n

set_dft_signal -view existing_dft -type TestMode  -active_state 1 -port scan_test_en

# Define manually created scan interface
set_dft_signal -view spec -type ScanDataIn -port scan_in

set_dft_signal -view spec -type ScanEnable -port scan_en

set_dft_signal -view spec -type ScanDataOut -port scan_out

# Define one scan chain
set_scan_configuration -chain_count 1


# Create and check the test protocol
create_test_protocol

# Run DFT rule checks
dft_drc -verbose > dft_drc_dualcrt.rpt
dft_drc -coverage_estimate > coverage_dualcrt.rpt



# 5. Export Mapped Gate Netlist & Reports
change_names -rules verilog -verbose -hierarchy
write -hierarchy -format verilog -output "s386_dualcrt_netlist.v"

report_scan_chain       > scanchain_dualcrt_report.rpt
report_area   -hierarchy > area_dualcrt.rpt
report_timing            > timing_dualcrt.rpt
report_power             > power_dualcrt_estimated.rpt
report_qor               > qor_dualcrt.rpt
report_dft_drc_violations > drc_violation_dualcrt.rpt

puts "========================================================="
puts " DUAL Tier new COMPLETE: Netlist -> s386_dual_netlist.v"
puts "========================================================="
