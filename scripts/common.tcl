set root [file normalize [file join [file dirname [info script]] ..]]
foreach key {SLOW_DB FAST_DB} {
    if {![info exists ::env($key)] || ![file isfile $::env($key)]} {
        error "Set $key to the path of the lab standard-cell .db"
    }
}
