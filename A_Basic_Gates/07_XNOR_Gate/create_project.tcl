set src_dir [file dirname [file normalize [info script]]]
set repo_dir [file normalize [file join $src_dir ../..]]
set build_dir [file join $repo_dir build xnor_gate]

create_project xnor_gate $build_dir -part xc7a35tcpg236-1

set_property target_language Verilog [current_project]
set_property simulator_language Mixed [current_project]

add_files -fileset sources_1 [file join $src_dir xnor_gate.v]
add_files -fileset sim_1 [file join $src_dir xnor_gate_tb.v]
add_files -fileset constrs_1 [file join $src_dir xnor_gate.xdc]

set_property top xnor_gate [get_filesets sources_1]
set_property top xnor_gate_tb [get_filesets sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1