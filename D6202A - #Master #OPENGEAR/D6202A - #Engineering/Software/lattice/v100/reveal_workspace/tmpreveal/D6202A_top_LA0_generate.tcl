#!/usr/local/bin/tclsh

set Para(cmd) ""
if ![catch {set temp $argc} result] {
    if {$argc > 0} {
        for {set i 0} {$i < $argc} {incr i 2} {
            set temp [lindex $argv $i]
            set temp [string range $temp 1 end]
            lappend argv_list $temp
            lappend value_list [lindex $argv [expr $i+1]]
        }
        foreach argument $argv_list value $value_list {
            switch $argument {
                "cmd" {set Para(cmd) $value;}
            }
        }
    }
}
#IP Core information
set Para(ProjectPath) "h:/open gear/d62xx/d6202a/software/lattice/v100/"
set Para(BuildDir) "h:/open gear/d62xx/d6202a/software/lattice/v100//reveal_workspace/tmpreveal"
set Para(Module) "reveal"
set Para(ModuleName) "D6202A_top_LA0"
set Para(lib) "C:/ispTOOLS7_0_STRT/module/reveal/lib"
set Para(CoreName) "reveal"
set Para(family) "mg5g00"
set Para(Family) "LatticeXP"
set Para(design) "Pure VHDL"

#environment
lappend auto_path "C:/ispTOOLS7_0_STRT/module/reveal/gui"
lappend auto_path "C:/ispTOOLS7_0_STRT/module/reveal/script"
lappend auto_path "C:/ispTOOLS7_0_STRT/ispcpld/tcltk/lib/ipwidgets/runproc"
set Para(install_dir) "C:/ispTOOLS7_0_STRT"

#include tcl package
package require Core_Generate
package require runcmd
#excute GenerateCore
set Para(result) [GenerateCore]

