set out_dir "D:/Design_Verification/Verilog/Lab2/outputs"
file mkdir "$out_dir/schematics"
file mkdir "$out_dir/waveforms"

# Set to 1 to export RTL schematic PDFs (note: write_schematic -format pdf requires Vivado GUI)
set run_schematics 0

# Open project automatically when running in batch mode
if {[llength [get_projects -quiet]] == 0} {
    open_project "D:/Design_Verification/Design_Verification_Vivado/Design_Verification_Vivado.xpr"
}

# Avoid Vivado GUI/multithread spawn crashes during batch elaboration
set_param general.maxThreads 1

# Close any open design or simulation first
catch { close_sim -force }
catch { close_design }

# Temporarily disable AutoDisabled so all Lab2 files are visible to synth_design and xsim
set prev_mgmt [get_property source_mgmt_mode [current_project]]
set_property source_mgmt_mode None [current_project]
set_property is_enabled true [get_files -of_objects [get_filesets sources_1]]
set_property is_enabled true [get_files -of_objects [get_filesets sim_1]]

# Ensure full_adder.v compiles before modules that instantiate it (ripple_4bit, sub_adder)
catch { reorder_files -fileset sources_1 -front [get_files full_adder.v] }

set rtl_modules {
    half_adder full_adder half_sub full_sub ripple_4bit look_ahead sub_adder
    encoder4x2 priority_encoder4x2 decoder2x4 mux2X1 comparator
    sr dff tff jk
    buffer_reg siso sipo piso pipo ring johnson bidir_circular bidir up_down mod12
}

set rtl_ok 0
set rtl_fail {}
if {$run_schematics} {
    foreach mod $rtl_modules {
        puts "=== Elaborating RTL: $mod ==="
        if {[catch {
            set_property top $mod [get_filesets sources_1]
            synth_design -rtl -name rtl_1 -top $mod
            write_schematic -format pdf -orientation landscape -force "$out_dir/schematics/${mod}.pdf"
            close_design
        } err]} {
            puts "ERROR on RTL $mod: $err"
            lappend rtl_fail $mod
            catch { close_design }
        } else {
            incr rtl_ok
        }
    }
}

# Save/restore original simulation runtime cleanly (get_property takes positional args)
set prev_runtime "1000ns"
catch { set prev_runtime [get_property xsim.simulate.runtime [get_filesets sim_1]] }
set_property xsim.simulate.runtime 0 [get_filesets sim_1]

set tb_modules {
    half_adder_tb full_adder_tb half_sub_tb full_sub_tb ripple_4bit_tb look_ahead_tb sub_adder_tb
    encoder4x2_tb priority_encoder4x2_tb decoder2x4_tb mux2X1_tb comparator_tb
    sr_tb dff_tb tff_dut jk_tb
    buffer_reg_tb siso_tb sipo_tb piso_tb pipo_tb ring_tb johnson_tb bidr_tb up_down_tb mod12_tb
}

set tb_ok 0
set tb_fail {}
foreach tb $tb_modules {
    puts "=== Simulating TB: $tb ==="
    if {[catch {
        set_property top $tb [get_filesets sim_1]
        launch_simulation
        restart
        open_vcd "$out_dir/waveforms/${tb}.vcd"
        log_vcd [get_objects -r *]
        run all
        close_vcd
        close_sim -force
    } err]} {
        puts "ERROR on TB $tb: $err"
        lappend tb_fail $tb
        catch { close_vcd }
        catch { close_sim -force }
    } else {
        incr tb_ok
    }
}

# Restore original project settings
catch { set_property xsim.simulate.runtime $prev_runtime [get_filesets sim_1] }
catch { set_property source_mgmt_mode $prev_mgmt [current_project] }

puts "========================================="
if {$run_schematics} {
    puts "RTL Schematics exported: $rtl_ok / [llength $rtl_modules]"
    if {[llength $rtl_fail] > 0} { puts "RTL Failed: $rtl_fail" }
}
puts "TB Waveforms exported:   $tb_ok / [llength $tb_modules]"
if {[llength $tb_fail] > 0} { puts "TB Failed:  $tb_fail" }
puts "Output folder: $out_dir"
puts "========================================="
