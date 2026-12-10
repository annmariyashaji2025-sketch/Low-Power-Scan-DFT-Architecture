# 1. Setup Environment and TSMC 65nm Library
set_svf "s1423_dualcrt4.svf"
set search_path "/home/synopsys/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplushpbwp_140a ."
set target_library "tcbn65gplushpbwptc.db"
set link_library   "* tcbn65gplushpbwptc.db"

# 2. Read and Link RTL
read_verilog "s1423_dual_4seg.v"
current_design s1423_dual_4seg
link
check_design > check_design_dualcrt4.rpt

# 3. Timing Constraints (50 MHz Test Clock)
create_clock -name clk -period 20.0 [get_ports clk]
set_load 1.0 [all_outputs]
check_timing > check_timing_dualcrt4.rpt

# 4. Standard Synthesis (No insert_dft; scan already present)
compile_ultra

# Preserve the explicitly instantiated ICG cells
#set_dont_touch [get_cells icg0] true
#set_dont_touch [get_cells icg1] true
#set_dont_touch [get_cells icg2] true
#set_dont_touch [get_cells icg3] true

# Define generated clocks from the ICG outputs
create_generated_clock -name gclk_seg0 -source [get_ports clk] -master_clock clk [get_pins icg0/Q]

create_generated_clock -name gclk_seg1 -source [get_ports clk] -master_clock clk [get_pins icg1/Q]
create_generated_clock -name gclk_seg2 -source [get_ports clk] -master_clock clk [get_pins icg2/Q]
create_generated_clock -name gclk_seg3 -source [get_ports clk] -master_clock clk [get_pins icg3/Q]

report_clock > clocks_dualcrt4.rpt
report_clock -attributes >> clocks_dualcrt4.rpt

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
dft_drc -verbose > dft_drc_dualcrt4.rpt
dft_drc -coverage_estimate > coverage_dualcrt4.rpt



# 5. Export Mapped Gate Netlist & Reports
change_names -rules verilog -verbose -hierarchy
write -hierarchy -format verilog -output "s1423_dualcrt4_netlist.v"

report_scan_chain       > scanchain_dualcrt4_report.rpt
report_area   -hierarchy > area_dualcrt4.rpt
report_timing            > timing_dualcrt4.rpt
report_power             > power_dual_estimatedcrt4.rpt
report_qor               > qor_dualcrt4.rpt
report_dft_drc_violations > drc_violation_dualcrt4.rpt

puts "========================================================="
puts " DUAL Tier new COMPLETE: Netlist -> s1423_dual_netlist.v"
puts "========================================================="
