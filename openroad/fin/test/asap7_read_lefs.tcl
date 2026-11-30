set fin_asap7_test_dir [file dirname [file normalize [info script]]]
source [file join $fin_asap7_test_dir asap7 asap7.vars]
read_lef [file join $fin_asap7_test_dir $tech_lef]
foreach lef [concat [list $std_cell_lef] $extra_lef] {
  read_lef [file join $fin_asap7_test_dir $lef]
}
unset fin_asap7_test_dir
