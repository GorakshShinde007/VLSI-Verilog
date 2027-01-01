set src [file dirname [file normalize [info script]]]
set project_dir [file normalize [file join $src .. .. build or_gate]]
if {[file exists [file join $project_dir or_gate.xpr]]} {
    error "Project already exists. Open $project_dir/or_gate.xpr in Vivado."
}
create_project or_gate $project_dir -part xc7a35tcpg236-1
set_property target_language Verilog [current_project]
add_files -fileset sources_1 [file join $src or_gate.v]
add_files -fileset sim_1 [file join $src or_gate_tb.v]
add_files -fileset constrs_1 [file join $src or_gate.xdc]
set_property top or_gate [get_filesets sources_1]
set_property top or_gate_tb [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
