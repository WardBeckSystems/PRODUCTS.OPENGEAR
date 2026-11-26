if { [catch {
new_project -name d6202a_top -folder {"h:/open gear/d62xx/d6202a/software/lattice"} -createimpl_name "d6202a_top_impl" -force
source "C:/ispTOOLS7_0/ispcpld/bin/chipsim_cmd.tcl"
LS_VHD_Add_Input_File d6202a.sty {./vhdl/i2sx4_aes.vhd d6202a_top.vhd}
setup_design -design=d6202a_top
setup_design -manufacturer Lattice -family "LATTICEXP" -part LFXP3C -speed 5 -package TQFP100
setup_design -basename d6202a_top
setup_design -frequency=400
setup_design -input_delay=0
setup_design -output_delay=0
setup_design -vendor_constraint_file=false
setup_design -encoding=auto
setup_analysis -critical_paths -num_critical_paths=3
setup_design -retiming
compile
synthesize
report_timing -all_clocks
setup_analysis -summary -num_summary_paths=10
save_impl
file copy -force "./d6202a_top_impl/d6202a_top.edf" d6202a_top.edi
} result]} {
save_impl
close_project
exit 1"}
