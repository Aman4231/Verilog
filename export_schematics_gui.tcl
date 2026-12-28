set out_dir "D:/Design_Verification/Verilog/Lab2/outputs"
set svg_dir "$out_dir/schematics_svg"
set pdf_dir "$out_dir/schematics"
set log_file "$out_dir/schematic_progress.log"

file mkdir $svg_dir
file mkdir $pdf_dir

set lf [open $log_file "a"]
puts $lf "=== Started schematic export at [clock format [clock seconds]] ==="
flush $lf

# Open project automatically if none is open
if {[llength [get_projects -quiet]] == 0} {
    open_project "D:/Design_Verification/Design_Verification_Vivado/Design_Verification_Vivado.xpr"
}

# Prevent Vivado GUI multithread spawn crashes
set_param general.maxThreads 1

catch { close_sim -force }
catch { close_design }

# Enable all Lab2 sources (clears AutoDisabled)
set prev_mgmt [get_property source_mgmt_mode [current_project]]
set_property source_mgmt_mode None [current_project]
set_property is_enabled true [get_files -of_objects [get_filesets sources_1]]
catch { reorder_files -fileset sources_1 -front [get_files full_adder.v] }

set rtl_modules {
    half_adder full_adder half_sub full_sub ripple_4bit look_ahead sub_adder
    encoder4x2 priority_encoder4x2 decoder2x4 mux2X1 comparator
    sr dff tff jk
    buffer_reg siso sipo piso pipo ring johnson bidir_circular bidir up_down mod12
}

set ok 0
set skipped 0
set failed {}

foreach mod $rtl_modules {
    set svg_path "$svg_dir/${mod}.svg"
    set pdf_path "$pdf_dir/${mod}.pdf"

    # Resumable: skip if already exported
    if {([file exists $svg_path] && [file size $svg_path] > 0)} {
        puts "SKIP (already exported): $mod"
        puts $lf "SKIP: $mod"
        flush $lf
        incr skipped
        continue
    }

    puts "=== Elaborating & exporting: $mod ==="
    puts $lf "START: $mod"
    flush $lf

    if {[catch {
        set_property top $mod [get_filesets sources_1]
        synth_design -rtl -name rtl_1 -top $mod
        if {[catch { write_schematic -format svg -force $svg_path } svg_err]} {
            puts "  SVG fallback to PDF for $mod: $svg_err"
            write_schematic -format pdf -orientation landscape -force $pdf_path
        }
        close_design
        catch { update idletasks }
        after 2000
    } err]} {
        puts "ERROR on $mod: $err"
        puts $lf "FAIL: $mod -> $err"
        flush $lf
        lappend failed $mod
        catch { close_design }
        catch { update idletasks }
        after 2000
    } else {
        puts $lf "OK: $mod"
        flush $lf
        incr ok
    }
}

catch { set_property source_mgmt_mode $prev_mgmt [current_project] }

puts "========================================="
puts "Schematics exported: $ok new, $skipped skipped, [llength $failed] failed"
if {[llength $failed] > 0} { puts "Failed: $failed" }
puts "Folder: $svg_dir"
puts "========================================="

puts $lf "DONE: $ok new, $skipped skipped, [llength $failed] failed ($failed)"
close $lf
