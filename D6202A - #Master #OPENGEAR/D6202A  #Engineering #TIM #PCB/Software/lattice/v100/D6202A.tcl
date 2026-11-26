
########## Tcl recorder starts at 01/31/08 11:30:10 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Hierarchy
if [runCmd "\"$cpld_bin/vhd2jhd\" \"d6202a_top.vhd\" -o \"d6202a_top.jhd\" -m \"$install_dir/ispcpld/generic/lib/vhd/location.map\" -p \"$install_dir/ispcpld/generic/lib\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 01/31/08 11:30:10 ###########


########## Tcl recorder starts at 01/31/08 11:31:42 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Hierarchy
if [runCmd "\"$cpld_bin/vhd2jhd\" \"d6202a_top.vhd\" -o \"d6202a_top.jhd\" -m \"$install_dir/ispcpld/generic/lib/vhd/location.map\" -p \"$install_dir/ispcpld/generic/lib\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 01/31/08 11:31:42 ###########


########## Tcl recorder starts at 01/31/08 11:32:04 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Map Design
if [catch {open d6202a.rvp w} rspFile] {
	puts stderr "Cannot create response file d6202a.rvp: $rspFile"
} else {
	puts $rspFile "STYFILENAME=d6202a.sty
PROJECT=d6202a
ENTRY=Pure VHDL
WORKING_PATH=$proj_dir
MODULE=D6202A_top
TOP_FILE=d6202a_top.vhd
EDF_FILE_LIST=d6202a_top.vhd
VHDL_FILE_LIST=d6202a_top.vhd
VERILOG_FILE_LIST=d6202a.h 
DEVICEPART=LFXP3C-5T100C
"
	close $rspFile
}
if [catch {open D6202A_top_precision.tcl w} rspFile] {
	puts stderr "Cannot create response file D6202A_top_precision.tcl: $rspFile"
} else {
	puts $rspFile "if {  \[catch {
new_project -name D6202A_top -folder {\"$proj_dir\"} -createimpl_name \"D6202A_top_impl\" -force
source \"$cpld_bin/chipsim_cmd.tcl\"
LS_VHD_Add_Input_File d6202a.sty {d6202a_top.vhd}
setup_design -design=D6202A_top
setup_design -manufacturer Lattice -family \"LATTICEXP\" -part LFXP3C -speed 5 -package TQFP100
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
file copy -force \"./D6202A_top_impl/D6202A_top.edf\" D6202A_top.edi
} result\] } {
save_impl
close_project
exit 1\"}
"
	close $rspFile
}
if [runCmd "\"$install_dir/precision/bin/precision\" -shell -file D6202A_top_precision.tcl -logfile D6202A_top.srp"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/edif2ngd\" -l LatticeXP -d LFXP3C \"D6202A_top.edi\" \"D6202A_top.ngo\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/edfupdate\" -t \"d6202a.tcy\" -w \"D6202A_top.ngo\" -m \"D6202A_top.ngo\" \"d6202a.ngx\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/ngdbuild\" -a LatticeXP -d LFXP3C -p \"$fpga_dir/mg5g00/data\" \"D6202A_top.ngo\" \"d6202a.ngd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/map\" -a LatticeXP -p LFXP3C -t TQFP100 -s 5 \"d6202a.ngd\" -o \"d6202a_map.ncd\" -mp \"d6202a.mrp\" \"d6202a.lpf\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 01/31/08 11:32:04 ###########


########## Tcl recorder starts at 01/31/08 11:32:41 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Edit Preferences (ASCII)
# - none -
# Application to view the Process: 
# Edit Preferences (ASCII)
if [runCmd "\"$cpld_bin/synedit\" -t \"d6202a.ngd\" -i \"d6202a.lpf\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 01/31/08 11:32:41 ###########


########## Tcl recorder starts at 01/31/08 11:33:00 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Design Planner (Pre-Map)
# - none -
# Application to view the Process: 
# Design Planner (Pre-Map)
if [catch {open lattice.rsb w} rspFile] {
	puts stderr "Cannot create response file lattice.rsb: $rspFile"
} else {
	puts $rspFile "-inp \"d6202a.ngd\" -dir \"$proj_dir\" -prj \"d6202a\" -gui -touch ngd -a LatticeXP -p LFXP3C -t TQFP100 -lpf \"d6202a.lpf\" -msg \"Pre-Map Design Floorplan\"
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/flmainappw\" @lattice.rsb"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 01/31/08 11:33:00 ###########


########## Tcl recorder starts at 01/31/08 11:35:06 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Edit Preferences (ASCII)
# - none -
# Application to view the Process: 
# Edit Preferences (ASCII)
if [runCmd "\"$cpld_bin/synedit\" -t \"d6202a.ngd\" -i \"d6202a.lpf\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 01/31/08 11:35:06 ###########


########## Tcl recorder starts at 01/31/08 11:42:52 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Hierarchy
if [runCmd "\"$cpld_bin/vhd2jhd\" \"d6202a_top.vhd\" -o \"d6202a_top.jhd\" -m \"$install_dir/ispcpld/generic/lib/vhd/location.map\" -p \"$install_dir/ispcpld/generic/lib\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 01/31/08 11:42:52 ###########


########## Tcl recorder starts at 01/31/08 11:42:54 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Design Planner (Pre-Map)
if [catch {open d6202a.rvp w} rspFile] {
	puts stderr "Cannot create response file d6202a.rvp: $rspFile"
} else {
	puts $rspFile "STYFILENAME=d6202a.sty
PROJECT=d6202a
ENTRY=Pure VHDL
WORKING_PATH=$proj_dir
MODULE=D6202A_top
TOP_FILE=d6202a_top.vhd
EDF_FILE_LIST=d6202a_top.vhd
VHDL_FILE_LIST=d6202a_top.vhd
VERILOG_FILE_LIST=d6202a.h 
DEVICEPART=LFXP3C-5T100C
"
	close $rspFile
}
if [catch {open D6202A_top_precision.tcl w} rspFile] {
	puts stderr "Cannot create response file D6202A_top_precision.tcl: $rspFile"
} else {
	puts $rspFile "if {  \[catch {
new_project -name D6202A_top -folder {\"$proj_dir\"} -createimpl_name \"D6202A_top_impl\" -force
source \"$cpld_bin/chipsim_cmd.tcl\"
LS_VHD_Add_Input_File d6202a.sty {d6202a_top.vhd}
setup_design -design=D6202A_top
setup_design -manufacturer Lattice -family \"LATTICEXP\" -part LFXP3C -speed 5 -package TQFP100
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
file copy -force \"./D6202A_top_impl/D6202A_top.edf\" D6202A_top.edi
} result\] } {
save_impl
close_project
exit 1\"}
"
	close $rspFile
}
if [runCmd "\"$install_dir/precision/bin/precision\" -shell -file D6202A_top_precision.tcl -logfile D6202A_top.srp"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/edif2ngd\" -l LatticeXP -d LFXP3C \"D6202A_top.edi\" \"D6202A_top.ngo\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/edfupdate\" -t \"d6202a.tcy\" -w \"D6202A_top.ngo\" -m \"D6202A_top.ngo\" \"d6202a.ngx\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/ngdbuild\" -a LatticeXP -d LFXP3C -p \"$fpga_dir/mg5g00/data\" \"D6202A_top.ngo\" \"d6202a.ngd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
# Application to view the Process: 
# Design Planner (Pre-Map)
if [catch {open lattice.rsb w} rspFile] {
	puts stderr "Cannot create response file lattice.rsb: $rspFile"
} else {
	puts $rspFile "-inp \"d6202a.ngd\" -dir \"$proj_dir\" -prj \"d6202a\" -gui -touch ngd -a LatticeXP -p LFXP3C -t TQFP100 -lpf \"d6202a.lpf\" -msg \"Pre-Map Design Floorplan\"
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/flmainappw\" @lattice.rsb"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 01/31/08 11:42:54 ###########


########## Tcl recorder starts at 01/31/08 11:44:20 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Design Planner (Pre-Map)
# - none -
# Application to view the Process: 
# Design Planner (Pre-Map)
if [catch {open lattice.rsb w} rspFile] {
	puts stderr "Cannot create response file lattice.rsb: $rspFile"
} else {
	puts $rspFile "-inp \"d6202a.ngd\" -dir \"$proj_dir\" -prj \"d6202a\" -gui -touch ngd -a LatticeXP -p LFXP3C -t TQFP100 -lpf \"d6202a.lpf\" -msg \"Pre-Map Design Floorplan\"
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/flmainappw\" @lattice.rsb"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 01/31/08 11:44:20 ###########


########## Tcl recorder starts at 01/31/08 11:45:01 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Generate Data File (JEDEC)
if [runCmd "\"$fpga_bin/map\" -a LatticeXP -p LFXP3C -t TQFP100 -s 5 \"d6202a.ngd\" -o \"d6202a_map.ncd\" -mp \"d6202a.mrp\" \"d6202a.lpf\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [catch {open d6202a.cm2 w} rspFile] {
	puts stderr "Cannot create response file d6202a.cm2: $rspFile"
} else {
	puts $rspFile "-t d6202a.mt
-to d6202a.tw1
-o d6202a.tcm
-log d6202a.log
-pr d6202a.prf
-rpt d6202a.mrp
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/checkpoint\" -m -f \"d6202a.cmm\" -f \"d6202a.cm2\" -arch LatticeXP \"d6202a_map.ncd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
file delete d6202a.cm2
if [catch {open d6202a.p2t w} rspFile] {
	puts stderr "Cannot create response file d6202a.p2t: $rspFile"
} else {
	puts $rspFile "-w
-i 6
-l 5
-n 1
-t 1
-s 1
-c 0
-e 0
-exp parPlcInLimit=0
-exp parPlcInNeighborSize=1
-exp parPathBased=OFF
-exp parHold=OFF
"
	close $rspFile
}
if [catch {open d6202a.p3t w} rspFile] {
	puts stderr "Cannot create response file d6202a.p3t: $rspFile"
} else {
	puts $rspFile "-rem
-log d6202a.log
-o d6202a_mp.par
-pr d6202a.prf
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/multipar\" -p d6202a.p2t -f \"d6202a.p3t\" \"d6202a_map.ncd\" \"d6202a.ncd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [catch {open d6202a.cm2 w} rspFile] {
	puts stderr "Cannot create response file d6202a.cm2: $rspFile"
} else {
	puts $rspFile "-t d6202a.pt
-to d6202a.twr
-o d6202a.tcp
-log d6202a.log
-pr d6202a.prf
-rpt d6202a.par
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/checkpoint\" -p -f \"d6202a.cmp\" -f \"d6202a.cm2\" -arch LatticeXP \"d6202a.ncd\" -l 60"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
file delete d6202a.cm2
if [catch {open d6202a.t2b w} rspFile] {
	puts stderr "Cannot create response file d6202a.t2b: $rspFile"
} else {
	puts $rspFile "-g CfgMode:Disable
-g ReadBack:Flash
-g ReadCapture:Disable
-g RamCfg:Reset
-g ES:No
"
	close $rspFile
}
if [runCmd "\"$fpga_bin/bitgen\" -f \"d6202a.t2b\" -w \"d6202a.ncd\" \"d6202a.prf\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$cpld_bin/synsvf\" -exe \"$install_dir/ispvmsystem/ispufw\" -prj d6202a -if d6202a.bit -log d6202a.prm -b2j -optoft -jed -of d6202a.jed -comment d6202a.alt "] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 01/31/08 11:45:01 ###########


########## Tcl recorder starts at 04/04/08 11:33:01 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# I/O Placement
if [catch {open D6202A_top_precision.tcl w} rspFile] {
	puts stderr "Cannot create response file D6202A_top_precision.tcl: $rspFile"
} else {
	puts $rspFile "if {  \[catch {
new_project -name D6202A_top -folder {\"$proj_dir\"} -createimpl_name \"D6202A_top_impl\" -force
source \"$cpld_bin/chipsim_cmd.tcl\"
LS_VHD_Add_Input_File d6202a.sty {d6202a_top.vhd}
setup_design -design=D6202A_top
setup_design -manufacturer Lattice -family \"LatticeXP\" -part LFXP3C -speed 5 -package TQFP100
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
file copy -force \"./D6202A_top_impl/D6202A_top.edf\" D6202A_top.edj
} result\] } {
save_impl
close_project
exit 1\"}
"
	close $rspFile
}
if [runCmd "\"$install_dir/precision/bin/precision\" -shell -file D6202A_top_precision.tcl -logfile D6202A_top.srp"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/edif2ngd\" -l LatticeXP -d LFXP3C \"D6202A_top.edj\" \"D6202A_top.ngo\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/edfupdate\" -t \"d6202a.tcy\" -w \"D6202A_top.ngo\" -m \"D6202A_top.ngo\" \"d6202a.ngx\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/ngdbuild\" -a LatticeXP -d LFXP3C -p \"$fpga_dir/mg5g00/data\" -dt \"D6202A_top.ngo\" \"d6202a.ngd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/map\" -a LatticeXP -p LFXP3C -t TQFP100 -s 5 \"d6202a.ngd\" -o \"d6202a_map.ncd\" \"d6202a.lpf\" -mp \"d6202a.mrp\" -u"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [catch {open d6202a.cm2 w} rspFile] {
	puts stderr "Cannot create response file d6202a.cm2: $rspFile"
} else {
	puts $rspFile "-t d6202a.mt
-to d6202a.tw1
-o d6202a.tcm
-log d6202a.log
-pr d6202a.prf
-rpt d6202a.mrp
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/checkpoint\" -m -f \"d6202a.cmm\" -f \"d6202a.cm2\" -arch LatticeXP \"d6202a_map.ncd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
file delete d6202a.cm2
if [catch {open d6202a.p2t w} rspFile] {
	puts stderr "Cannot create response file d6202a.p2t: $rspFile"
} else {
	puts $rspFile "-w
-i 6
-l 5
-n 1
-t 1
-s 1
-c 0
-e 0
-io
-exp parPlcInLimit=0
-exp parPlcInNeighborSize=1
-exp parPathBased=OFF
-exp parHold=OFF
"
	close $rspFile
}
if [catch {open d6202a.p3t w} rspFile] {
	puts stderr "Cannot create response file d6202a.p3t: $rspFile"
} else {
	puts $rspFile "-rem
-log d6202a.log
-o d6202a_mp.par
-pr d6202a.prf
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/multipar\" -p d6202a.p2t -f \"d6202a.p3t\" \"d6202a_map.ncd\" \"d6202a.ncd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 04/04/08 11:33:01 ###########


########## Tcl recorder starts at 04/04/08 11:51:54 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Hierarchy
if [runCmd "\"$cpld_bin/vhd2jhd\" \"d6202a_top.vhd\" -o \"d6202a_top.jhd\" -m \"$install_dir/ispcpld/generic/lib/vhd/location.map\" -p \"$install_dir/ispcpld/generic/lib\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 04/04/08 11:51:54 ###########


########## Tcl recorder starts at 04/04/08 11:52:05 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Map Report
if [catch {open d6202a.rvp w} rspFile] {
	puts stderr "Cannot create response file d6202a.rvp: $rspFile"
} else {
	puts $rspFile "STYFILENAME=d6202a.sty
PROJECT=d6202a
ENTRY=Pure VHDL
WORKING_PATH=$proj_dir
MODULE=D6202A_top
TOP_FILE=d6202a_top.vhd
EDF_FILE_LIST=d6202a_top.vhd
VHDL_FILE_LIST=d6202a_top.vhd
VERILOG_FILE_LIST=d6202a.h 
DEVICEPART=LFXP3C-5T100C
"
	close $rspFile
}
if [catch {open D6202A_top_precision.tcl w} rspFile] {
	puts stderr "Cannot create response file D6202A_top_precision.tcl: $rspFile"
} else {
	puts $rspFile "if {  \[catch {
new_project -name D6202A_top -folder {\"$proj_dir\"} -createimpl_name \"D6202A_top_impl\" -force
source \"$cpld_bin/chipsim_cmd.tcl\"
LS_VHD_Add_Input_File d6202a.sty {d6202a_top.vhd}
setup_design -design=D6202A_top
setup_design -manufacturer Lattice -family \"LATTICEXP\" -part LFXP3C -speed 5 -package TQFP100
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
file copy -force \"./D6202A_top_impl/D6202A_top.edf\" D6202A_top.edi
} result\] } {
save_impl
close_project
exit 1\"}
"
	close $rspFile
}
if [runCmd "\"$install_dir/precision/bin/precision\" -shell -file D6202A_top_precision.tcl -logfile D6202A_top.srp"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/edif2ngd\" -l LatticeXP -d LFXP3C \"D6202A_top.edi\" \"D6202A_top.ngo\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/edfupdate\" -t \"d6202a.tcy\" -w \"D6202A_top.ngo\" -m \"D6202A_top.ngo\" \"d6202a.ngx\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/ngdbuild\" -a LatticeXP -d LFXP3C -p \"$fpga_dir/mg5g00/data\" \"D6202A_top.ngo\" \"d6202a.ngd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/map\" -a LatticeXP -p LFXP3C -t TQFP100 -s 5 \"d6202a.ngd\" -o \"d6202a_map.ncd\" -mp \"d6202a.mrp\" \"d6202a.lpf\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 04/04/08 11:52:05 ###########


########## Tcl recorder starts at 04/04/08 12:00:39 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Hierarchy
if [runCmd "\"$cpld_bin/vhd2jhd\" \"d6202a_top.vhd\" -o \"d6202a_top.jhd\" -m \"$install_dir/ispcpld/generic/lib/vhd/location.map\" -p \"$install_dir/ispcpld/generic/lib\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 04/04/08 12:00:39 ###########


########## Tcl recorder starts at 04/04/08 12:00:41 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Design Planner (Pre-Map)
if [catch {open D6202A_top_precision.tcl w} rspFile] {
	puts stderr "Cannot create response file D6202A_top_precision.tcl: $rspFile"
} else {
	puts $rspFile "if {  \[catch {
new_project -name D6202A_top -folder {\"$proj_dir\"} -createimpl_name \"D6202A_top_impl\" -force
source \"$cpld_bin/chipsim_cmd.tcl\"
LS_VHD_Add_Input_File d6202a.sty {d6202a_top.vhd}
setup_design -design=D6202A_top
setup_design -manufacturer Lattice -family \"LatticeXP\" -part LFXP3C -speed 5 -package TQFP100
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
file copy -force \"./D6202A_top_impl/D6202A_top.edf\" D6202A_top.edj
} result\] } {
save_impl
close_project
exit 1\"}
"
	close $rspFile
}
if [runCmd "\"$install_dir/precision/bin/precision\" -shell -file D6202A_top_precision.tcl -logfile D6202A_top.srp"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/edif2ngd\" -l LatticeXP -d LFXP3C \"D6202A_top.edj\" \"D6202A_top.ngo\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/edfupdate\" -t \"d6202a.tcy\" -w \"D6202A_top.ngo\" -m \"D6202A_top.ngo\" \"d6202a.ngx\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [runCmd "\"$fpga_bin/ngdbuild\" -a LatticeXP -d LFXP3C -p \"$fpga_dir/mg5g00/data\" -dt \"D6202A_top.ngo\" \"d6202a.ngd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
# Application to view the Process: 
# Design Planner (Pre-Map)
if [catch {open lattice.rsb w} rspFile] {
	puts stderr "Cannot create response file lattice.rsb: $rspFile"
} else {
	puts $rspFile "-inp \"d6202a.ngd\" -dir \"$proj_dir\" -prj \"d6202a\" -gui -touch ngd -a LatticeXP -p LFXP3C -t TQFP100 -lpf \"d6202a.lpf\" -msg \"Pre-Map Design Floorplan\"
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/flmainappw\" @lattice.rsb"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 04/04/08 12:00:41 ###########


########## Tcl recorder starts at 04/04/08 12:03:52 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Design Planner (Pre-Map)
# - none -
# Application to view the Process: 
# Design Planner (Pre-Map)
if [catch {open lattice.rsb w} rspFile] {
	puts stderr "Cannot create response file lattice.rsb: $rspFile"
} else {
	puts $rspFile "-inp \"d6202a.ngd\" -dir \"$proj_dir\" -prj \"d6202a\" -gui -touch ngd -a LatticeXP -p LFXP3C -t TQFP100 -lpf \"d6202a.lpf\" -msg \"Pre-Map Design Floorplan\"
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/flmainappw\" @lattice.rsb"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 04/04/08 12:03:52 ###########


########## Tcl recorder starts at 04/04/08 12:05:08 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Design Planner (Pre-Map)
# - none -
# Application to view the Process: 
# Design Planner (Pre-Map)
if [catch {open lattice.rsb w} rspFile] {
	puts stderr "Cannot create response file lattice.rsb: $rspFile"
} else {
	puts $rspFile "-inp \"d6202a.ngd\" -dir \"$proj_dir\" -prj \"d6202a\" -gui -touch ngd -a LatticeXP -p LFXP3C -t TQFP100 -lpf \"d6202a.lpf\" -msg \"Pre-Map Design Floorplan\"
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/flmainappw\" @lattice.rsb"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 04/04/08 12:05:08 ###########


########## Tcl recorder starts at 04/04/08 12:05:57 ##########

set version "7.0"
set proj_dir "H:/OPEN GEAR/D62XX/D6202A/Software/lattice/v100"
cd $proj_dir

# Get directory paths
set pver $version
regsub -all {\.} $pver {_} pver
set lscfile "lsc_"
append lscfile $pver ".ini"
set lsvini_dir [lindex [array get env LSC_INI_PATH] 1]
set lsvini_path [file join $lsvini_dir $lscfile]
if {[catch {set fid [open $lsvini_path]} msg]} {
	 puts "File Open Error: $lsvini_path"
	 return false
} else {set data [read $fid]; close $fid }
foreach line [split $data '\n'] { 
	set lline [string tolower $line]
	set lline [string trim $lline]
	if {[string compare $lline "\[paths\]"] == 0} { set path 1; continue}
	if {$path && [regexp {^\[} $lline]} {set path 0; break}
	if {$path && [regexp {^bin} $lline]} {set cpld_bin $line; continue}
	if {$path && [regexp {^fpgapath} $lline]} {set fpga_dir $line; continue}
	if {$path && [regexp {^fpgabinpath} $lline]} {set fpga_bin $line}}

set cpld_bin [string range $cpld_bin [expr [string first "=" $cpld_bin]+1] end]
regsub -all "\"" $cpld_bin "" cpld_bin
set cpld_bin [file join $cpld_bin]
set install_dir [string range $cpld_bin 0 [expr [string first "ispcpld" $cpld_bin]-2]]
regsub -all "\"" $install_dir "" install_dir
set install_dir [file join $install_dir]
set fpga_dir [string range $fpga_dir [expr [string first "=" $fpga_dir]+1] end]
regsub -all "\"" $fpga_dir "" fpga_dir
set fpga_dir [file join $fpga_dir]
set fpga_bin [string range $fpga_bin [expr [string first "=" $fpga_bin]+1] end]
regsub -all "\"" $fpga_bin "" fpga_bin
set fpga_bin [file join $fpga_bin]

if {[string match "*$fpga_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$fpga_bin;$env(PATH)" }

if {[string match "*$cpld_bin;*" $env(PATH)] == 0 } {
   set env(PATH) "$cpld_bin;$env(PATH)" }

lappend auto_path [file join $install_dir "ispcpld" "tcltk" "lib" "ispwidget" "runproc"]
package require runcmd

# Commands to make the Process: 
# Placement Report
if [runCmd "\"$fpga_bin/map\" -a LatticeXP -p LFXP3C -t TQFP100 -s 5 \"d6202a.ngd\" -o \"d6202a_map.ncd\" \"d6202a.lpf\" -mp \"d6202a.mrp\" -u"] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
if [catch {open d6202a.cm2 w} rspFile] {
	puts stderr "Cannot create response file d6202a.cm2: $rspFile"
} else {
	puts $rspFile "-t d6202a.mt
-to d6202a.tw1
-o d6202a.tcm
-log d6202a.log
-pr d6202a.prf
-rpt d6202a.mrp
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/checkpoint\" -m -f \"d6202a.cmm\" -f \"d6202a.cm2\" -arch LatticeXP \"d6202a_map.ncd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}
file delete d6202a.cm2
if [catch {open d6202a.p2t w} rspFile] {
	puts stderr "Cannot create response file d6202a.p2t: $rspFile"
} else {
	puts $rspFile "-w
-i 6
-l 5
-n 1
-t 1
-s 1
-c 0
-e 0
-io
-exp parPlcInLimit=0
-exp parPlcInNeighborSize=1
-exp parPathBased=OFF
-exp parHold=OFF
"
	close $rspFile
}
if [catch {open d6202a.p3t w} rspFile] {
	puts stderr "Cannot create response file d6202a.p3t: $rspFile"
} else {
	puts $rspFile "-rem
-log d6202a.log
-o d6202a_mp.par
-pr d6202a.prf
"
	close $rspFile
}
if [runCmd "\"$cpld_bin/multipar\" -p d6202a.p2t -f \"d6202a.p3t\" \"d6202a_map.ncd\" \"d6202a.ncd\""] {
	return
} else {
	vwait done
	if [checkResult $done] {
		return
	}
}

########## Tcl recorder end at 04/04/08 12:05:57 ###########

