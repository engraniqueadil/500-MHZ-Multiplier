###############################################
# SDC for 8x8 → 16-bit multiplier (500 MHz)
###############################################

# --- Clock ---
create_clock -name clk -period 2.0 [get_ports clk]

# --- Input Delay (50%) ---
# Data arrives 1.0 ns after clock edge
set_input_delay 1.0 -clock clk [get_ports {a[*] b[*]}]

# --- Output Delay (75%) ---
# External device requires valid output by 1.5 ns
set_output_delay 1.5 -clock clk [get_ports {y[*]}]

# --- Reset is asynchronous — declare false path ---
set_false_path -from [get_ports rst_n]

###############################################

