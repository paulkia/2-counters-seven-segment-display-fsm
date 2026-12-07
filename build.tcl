# # Previous:
# set part "xc7a100tcsg324-1"
# set top_module "top"

# # Read all SystemVerilog sources and constraints
# read_verilog -sv [glob *.sv]
# read_xdc arty_a7_100t.xdc

# # Synthesize, Place, Route, and Generate Bitstream
# synth_design -top $top_module -part $part
# write_verilog -force post_synth.v
# opt_design
# place_design
# route_design

# # Write timing summary and bitstream
# report_timing_summary -file timing_summary.rpt
# write_bitstream -force "${top_module}.bit"
# report_utilization -file utilization.rpt

# exit

set part "xc7a100tcsg324-1"
set top_module "top"

read_verilog -sv [glob *.sv]
read_xdc arty_a7_100t.xdc

synth_design -top $top_module -part $part
# TODO: write_verilog -force post_synth.v   (the post-synthesis netlist)
write_verilog -force post_synth.v
# TODO: report_utilization -file utilization_synth.rpt   (compare with after-route later)
report_utilization -file utilization_synth.rpt

opt_design
place_design
route_design

report_timing_summary -file timing_summary.rpt
# TODO: report_utilization -file utilization.rpt
report_utilization -file utilization.rpt
# TODO (learning): report_cdc -file cdc.rpt
report_cdc -file cdc.rpt
# TODO (learning): report_clock_utilization -file clock_util.rpt
report_clock_utilization -file clock_util.rpt
# TODO (learning): report_methodology -file methodology.rpt
report_methodology -file methodology.rpt
# TODO (learning): report_power -file power.rpt
report_power -file power.rpt
# TODO (learning): write_checkpoint -force post_route.dcp
write_checkpoint -force post_route.dcp

write_bitstream -force "${top_module}.bit"
exit