
# 1. Primary clock constraint (100 MHz => 10.000 ns period, 50% duty cycle)
create_clock -period 10.000 -name sys_clk -waveform {0.000 5.000} [get_ports clk]

# 2. Clock uncertainty (jitter/margin) for realistic static timing analysis
set_clock_uncertainty 0.150 [get_clocks sys_clk]

# 3. Synchronous control inputs (rst_n, en) relative to sys_clk
set_input_delay -clock [get_clocks sys_clk] -max 2.500 [get_ports {rst_n en}]
set_input_delay -clock [get_clocks sys_clk] -min 0.500 [get_ports {rst_n en}]

# 4. Registered output bus (count[*]) relative to sys_clk
set_output_delay -clock [get_clocks sys_clk] -max 2.000 [get_ports {count[*]}]
set_output_delay -clock [get_clocks sys_clk] -min -0.500 [get_ports {count[*]}]

# 5. Example physical pin & I/O standard bindings (update for your board)
set_property IOSTANDARD LVCMOS33 [get_ports {clk rst_n en count[*]}]
set_property PACKAGE_PIN W5 [get_ports clk]