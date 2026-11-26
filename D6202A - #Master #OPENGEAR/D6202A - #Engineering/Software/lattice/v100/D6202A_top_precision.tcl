if { [catch {
new_project -name D6202A_top -folder {"h:/open gear/d62xx/d6202a/software/lattice/v100"} -createimpl_name "D6202A_top_impl" -force
source "C:/ispTOOLS7_0_STRT/ispcpld/bin/chipsim_cmd.tcl"
LS_VHD_Add_Input_File d6202a.sty {d6202a_top.vhd}
setup_design -design=D6202A_top
setup_design -manufacturer Lattice -family "LatticeXP" -part LFXP3C -speed 5 -package TQFP100
setup_design -basename D6202A_top
setup_design -frequency=400
setup_design -input_delay=0
setup_design -output_delay=0
setup_design -vendor_constraint_file=false
setup_design -encoding=auto
setup_analysis -critical_paths -num_critical_paths=3
setup_design -retiming
setup_design -gated_clock=0
setup_design -infer_gsr=true
compile
synthesize
report_timing -all_clocks
setup_analysis -summary -num_summary_paths=10
save_impl
file copy -force "./D6202A_top_impl/D6202A_top.edf" D6202A_top.edj
} result]} {
save_impl
close_project
exit 1"}
