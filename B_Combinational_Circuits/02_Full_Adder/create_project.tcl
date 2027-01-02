set src_dir [file dirname [file normalize [info script]]]
set repo_dir [file normalize [file join $src_dir ../..]]
set build_dir [file join $repo_dir build full_adder]

create_project full_adder $build_dir -part xc7a35tcpg236-1

set_property target_language Verilog [current_project]
set_property simulator_language Mixed [current_project]

add_files -fileset sources_1 [file join $src_dir full_adder.v]
add_files -fileset sim_1 [file join $src_dir full_adder_tb.v]
add_files -fileset constrs_1 [file join $src_dir full_adder.xdc]

set_property top full_adder [get_filesets sources_1]
set_property top full_adder_tb [get_filesets sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1