# PmodA JA1_P/JA1_N/JA2_P/JA2_N per Real Digital Boolean schematic.
# scope[0] = Cin stimulus, scope[1] = registered Cout,
# scope[2] = registered Sum MSB, scope[3] = 100 MHz clock reference.
set_property PACKAGE_PIN B13 [get_ports {scope[0]}]
set_property PACKAGE_PIN A13 [get_ports {scope[1]}]
set_property PACKAGE_PIN B14 [get_ports {scope[2]}]
set_property PACKAGE_PIN A14 [get_ports {scope[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {scope[*]}]
