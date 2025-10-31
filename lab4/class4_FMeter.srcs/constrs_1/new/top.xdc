#输入按键
set_property -dict {PACKAGE_PIN P17 IOSTANDARD LVCMOS18} [get_ports sys_clk]
set_property -dict {PACKAGE_PIN B16 IOSTANDARD LVCMOS18} [get_ports out_signal]

#------------------------------频率挡位LED-------------------------------
set_property -dict {PACKAGE_PIN F6 IOSTANDARD LVCMOS18} [get_ports led]
set_property -dict {PACKAGE_PIN G4 IOSTANDARD LVCMOS18} [get_ports led_o]
set_property -dict {PACKAGE_PIN P5 IOSTANDARD LVCMOS18} [get_ports SW7]
set_property -dict {PACKAGE_PIN P4 IOSTANDARD LVCMOS18} [get_ports SW6]

#输入信号频率选择
set_property -dict {PACKAGE_PIN R1 IOSTANDARD LVCMOS18} [get_ports {testmode[0]}]
set_property -dict {PACKAGE_PIN N4 IOSTANDARD LVCMOS18} [get_ports {testmode[1]}]


#------------------------------数码管片选-------------------------------
set_property -dict {PACKAGE_PIN G2 IOSTANDARD LVCMOS18} [get_ports {anode[3]}]
set_property -dict {PACKAGE_PIN C2 IOSTANDARD LVCMOS18} [get_ports {anode[2]}]
set_property -dict {PACKAGE_PIN C1 IOSTANDARD LVCMOS18} [get_ports {anode[1]}]
set_property -dict {PACKAGE_PIN H1 IOSTANDARD LVCMOS18} [get_ports {anode[0]}]

#------------------------------数码管显示-------------------------------
set_property -dict {PACKAGE_PIN B4 IOSTANDARD LVCMOS18} [get_ports {seg[6]}]
set_property -dict {PACKAGE_PIN A4 IOSTANDARD LVCMOS18} [get_ports {seg[5]}]
set_property -dict {PACKAGE_PIN A3 IOSTANDARD LVCMOS18} [get_ports {seg[4]}]
set_property -dict {PACKAGE_PIN B1 IOSTANDARD LVCMOS18} [get_ports {seg[3]}]
set_property -dict {PACKAGE_PIN A1 IOSTANDARD LVCMOS18} [get_ports {seg[2]}]
set_property -dict {PACKAGE_PIN B3 IOSTANDARD LVCMOS18} [get_ports {seg[1]}]
set_property -dict {PACKAGE_PIN B2 IOSTANDARD LVCMOS18} [get_ports {seg[0]}]
#set_property -dict {PACKAGE_PIN D5 IOSTANDARD LVCMOS33} [get_ports {seg[7]}]





