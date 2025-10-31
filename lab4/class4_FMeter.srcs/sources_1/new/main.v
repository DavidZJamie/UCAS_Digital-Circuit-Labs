`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 09:36:33
// Design Name: 
// Module Name: main
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module main(
    input wire sys_clk,       // 100MHz系统时钟
    //input wire rst_n,         // 复位信号
    input wire [1:0] testmode, // 拨码开关，用于选择测试信号频率
    input wire SW7,           // 拨码开关，用于选择量程
    input wire SW6,           // 拨码开关，用于选择外部信号
    input wire out_signal,    // 外部信号输入

    output wire led,          // 亮表示高频档，灭表示低频档
    output wire led_o,         // 亮外部信号，灭测试信号
    output wire [3:0] anode,  // 数码管位选信号
    output wire [6:0] seg     // 数码管段选信号
);

//wire rst = ~rst_n;
wire sigin;//测试信号输入


// 测试信号
test_signal u_test_signal (
    .sys_clk(sys_clk),
    //.reset(rst),
    .testmode(testmode),
    .SW6(SW6),
    .out_signal(out_signal),

    .sigin(sigin),
    .led_o(led_o)
);

// 频率计
FM u_FM (
    .sys_clk(sys_clk),
    //.rst_n(rst_n),
    .SW7(SW7),
    .signal_in(sigin),

    .led(led),
    .anode(anode),
    .seg(seg)
);

endmodule
