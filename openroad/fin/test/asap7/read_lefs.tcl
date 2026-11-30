set fin_asap7_dir [file dirname [file normalize [info script]]]
read_lef [file join $fin_asap7_dir asap7_tech_1x_201209.lef]
read_lef [file join $fin_asap7_dir asap7sc7p5t_28_R_1x_220121a.lef]
unset fin_asap7_dir
