# Legal Notice: (C)2012 Altera Corporation. All rights reserved.  Your
# use of Altera Corporation's design tools, logic functions and other
# software and tools, and its AMPP partner logic functions, and any
# output files any of the foregoing (including device programming or
# simulation files), and any associated documentation or information are
# expressly subject to the terms and conditions of the Altera Program
# License Subscription Agreement or other applicable license agreement,
# including, without limitation, that your use is for the sole purpose
# of programming logic devices manufactured by Altera and sold by Altera
# or its authorized distributors.  Please refer to the applicable
# agreement for further details.

#**************************************************************
# Timequest JTAG clock definition
#   Uncommenting the following lines will define the JTAG
#   clock in TimeQuest Timing Analyzer
#**************************************************************

#create_clock -period 10MHz {altera_reserved_tck}
#set_clock_groups -asynchronous -group {altera_reserved_tck}

#**************************************************************
# Set TCL Path Variables 
#**************************************************************

set 	s4gx230_fpga_bup_cpu 	s4gx230_fpga_bup_cpu:*
set 	s4gx230_fpga_bup_cpu_oci 	s4gx230_fpga_bup_cpu_nios2_oci:the_s4gx230_fpga_bup_cpu_nios2_oci
set 	s4gx230_fpga_bup_cpu_oci_break 	s4gx230_fpga_bup_cpu_nios2_oci_break:the_s4gx230_fpga_bup_cpu_nios2_oci_break
set 	s4gx230_fpga_bup_cpu_ocimem 	s4gx230_fpga_bup_cpu_nios2_ocimem:the_s4gx230_fpga_bup_cpu_nios2_ocimem
set 	s4gx230_fpga_bup_cpu_oci_debug 	s4gx230_fpga_bup_cpu_nios2_oci_debug:the_s4gx230_fpga_bup_cpu_nios2_oci_debug
set 	s4gx230_fpga_bup_cpu_wrapper 	s4gx230_fpga_bup_cpu_jtag_debug_module_wrapper:the_s4gx230_fpga_bup_cpu_jtag_debug_module_wrapper
set 	s4gx230_fpga_bup_cpu_jtag_tck 	s4gx230_fpga_bup_cpu_jtag_debug_module_tck:the_s4gx230_fpga_bup_cpu_jtag_debug_module_tck
set 	s4gx230_fpga_bup_cpu_jtag_sysclk 	s4gx230_fpga_bup_cpu_jtag_debug_module_sysclk:the_s4gx230_fpga_bup_cpu_jtag_debug_module_sysclk
set 	s4gx230_fpga_bup_cpu_oci_path 	 [format "%s|%s" $s4gx230_fpga_bup_cpu $s4gx230_fpga_bup_cpu_oci]
set 	s4gx230_fpga_bup_cpu_oci_break_path 	 [format "%s|%s" $s4gx230_fpga_bup_cpu_oci_path $s4gx230_fpga_bup_cpu_oci_break]
set 	s4gx230_fpga_bup_cpu_ocimem_path 	 [format "%s|%s" $s4gx230_fpga_bup_cpu_oci_path $s4gx230_fpga_bup_cpu_ocimem]
set 	s4gx230_fpga_bup_cpu_oci_debug_path 	 [format "%s|%s" $s4gx230_fpga_bup_cpu_oci_path $s4gx230_fpga_bup_cpu_oci_debug]
set 	s4gx230_fpga_bup_cpu_jtag_tck_path 	 [format "%s|%s|%s" $s4gx230_fpga_bup_cpu_oci_path $s4gx230_fpga_bup_cpu_wrapper $s4gx230_fpga_bup_cpu_jtag_tck]
set 	s4gx230_fpga_bup_cpu_jtag_sysclk_path 	 [format "%s|%s|%s" $s4gx230_fpga_bup_cpu_oci_path $s4gx230_fpga_bup_cpu_wrapper $s4gx230_fpga_bup_cpu_jtag_sysclk]
set 	s4gx230_fpga_bup_cpu_jtag_sr 	 [format "%s|*sr" $s4gx230_fpga_bup_cpu_jtag_tck_path]

#**************************************************************
# Set False Paths
#**************************************************************

set_false_path -from [get_keepers *$s4gx230_fpga_bup_cpu_oci_break_path|break_readreg*] -to [get_keepers *$s4gx230_fpga_bup_cpu_jtag_sr*]
set_false_path -from [get_keepers *$s4gx230_fpga_bup_cpu_oci_debug_path|*resetlatch]     -to [get_keepers *$s4gx230_fpga_bup_cpu_jtag_sr[33]]
set_false_path -from [get_keepers *$s4gx230_fpga_bup_cpu_oci_debug_path|monitor_ready]  -to [get_keepers *$s4gx230_fpga_bup_cpu_jtag_sr[0]]
set_false_path -from [get_keepers *$s4gx230_fpga_bup_cpu_oci_debug_path|monitor_error]  -to [get_keepers *$s4gx230_fpga_bup_cpu_jtag_sr[34]]
set_false_path -from [get_keepers *$s4gx230_fpga_bup_cpu_ocimem_path|*MonDReg*] -to [get_keepers *$s4gx230_fpga_bup_cpu_jtag_sr*]
set_false_path -from *$s4gx230_fpga_bup_cpu_jtag_sr*    -to *$s4gx230_fpga_bup_cpu_jtag_sysclk_path|*jdo*
set_false_path -from sld_hub:*|irf_reg* -to *$s4gx230_fpga_bup_cpu_jtag_sysclk_path|ir*
set_false_path -from sld_hub:*|sld_shadow_jsm:shadow_jsm|state[1] -to *$s4gx230_fpga_bup_cpu_oci_debug_path|monitor_go
