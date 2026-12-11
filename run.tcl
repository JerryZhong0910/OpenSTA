read_liberty pulse.lib
read_verilog top.v
link_design top
create_clock -name sample -period 80 -waveform {0 60} [get_ports clk]
set_propagated_clock [get_clocks sample]
set_input_transition 10 [get_ports clk]
report_check_types -min_period -min_pulse_width -verbose -digits 2
