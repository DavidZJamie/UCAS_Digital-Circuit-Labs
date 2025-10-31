`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/16 09:27:43
// Design Name: 
// Module Name: FM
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


module FM(
    input wire sys_clk,   // 100MHz参考时钟
    //input wire rst_n,        // 复位信号
    input wire signal_in,          // 待测信号（外部输入信号或其10分频信号）
    input wire SW7,          // 拨码开关，用于选择量程

    output wire led,// 亮表示高频档，灭表示低频档
    output wire [3:0] anode, // 数码管位选信号
    output wire [6:0] seg // 数码管段选信号
    );


// 内部信号
//wire rst=~rst_n;
wire clk_1Hz;
wire clk_1kHz;
wire enable;
wire clear;
wire latch;
wire [3:0] cnt0, cnt1, cnt2, cnt3;
wire [3:0] cnt0_latch, cnt1_latch, cnt2_latch, cnt3_latch;
wire divided_clk;// 分频后的信号

// 系统时钟模块
system_clock u_system_clock (
    .clk_100MHz(sys_clk),
    //.reset(rst),

    .clk_1Hz(clk_1Hz),
    .clk_1kHz(clk_1kHz)
);

// 控制信号模块
control_signal u_control_signal (
    .clk_1Hz(clk_1Hz),
    //.clk_1kHz(clk_1kHz),
    .clk_100MHz(sys_clk),
    //.reset(rst),

    .enable(enable),
    .clear(clear),
    .latch(latch)
);

// 分频模块
frequency_range u_frequency_range (
    //.reset(rst),
    .SW7(SW7),
    .signal_in(signal_in),

    .led(led),
    .signal_out(divided_clk)
);


// 计数器模块
counter u_counter (
    .clk(divided_clk),
    .enable(enable),
    .clear(clear),

    .cnt0(cnt0),
    .cnt1(cnt1),
    .cnt2(cnt2),
    .cnt3(cnt3)
);

// 16位锁存器模块
latch_16bit u_latch_16bit (
    .cnt0_in(cnt0),
    .cnt1_in(cnt1),
    .cnt2_in(cnt2),
    .cnt3_in(cnt3),
    .latch(latch),
    //.reset(rst),

    .cnt0(cnt0_latch),
    .cnt1(cnt1_latch),
    .cnt2(cnt2_latch),
    .cnt3(cnt3_latch)
);

// LED显示模块
led_dispaly u_led_dispaly (
    .clk_1kHz(clk_1kHz),
    //.reset(rst),
    .cnt0(cnt0_latch),
    .cnt1(cnt1_latch),
    .cnt2(cnt2_latch),
    .cnt3(cnt3_latch),

    .anode(anode),
    .seg(seg)
);

endmodule
