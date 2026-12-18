source [file join [file dirname [info script]] common.tcl]
set_app_var target_library [list $::env(SLOW_DB)]
set_app_var link_library [list * $::env(SLOW_DB) $::env(FAST_DB)]
set_min_library $::env(SLOW_DB) -min_version $::env(FAST_DB)
proc reports {out} {
    redirect -file $out/area.rpt {report_area -hierarchy}
    redirect -file $out/power.rpt {report_power -hierarchy}
    redirect -file $out/hold.rpt {report_timing -delay_type min -max_paths 100}
    redirect -file $out/setup.rpt {report_timing -delay_type max -max_paths 100}
    redirect -file $out/clocks.rpt {report_clock -attributes}
    redirect -file $out/constraints.rpt {report_constraint -all_violators}
}
