# 1. Target Library Setup (TSMC 65nm)
set search_path "/home/synopsys/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplushpbwp_140a ."
set target_library "tcbn65gplushpbwptc.db"
set link_library   "* tcbn65gplushpbwptc.db"

# 2. Read ONLY the Synthesized Gate Netlist
read_verilog "s1423_dualcrt4_netlist.v"
current_design s1423_dual_4seg
link

# 3. Read the SAIF Generated from QuestaSim
read_saif -input s1423_dual_4seg.saif -instance_name tb_s1423_dual4seg/dut -verbose
report_saif > saif_annotation_summary.rpt

# 4. Generate the Exact Dynamic Power Report
report_power -hierarchy > power_exact_dual4seg.rpt

