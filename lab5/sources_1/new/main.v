    `timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/27 14:24:15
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
    input wire clk_sys,          // 系统时钟信号
    input wire rst_n,          // 复位信号
    input wire uart_in,      // UART 输入信号

    output wire uart_out,    // UART 输出信号
    output wire [3:0] anode, // 数码管位选信号
    output wire [6:0] seg    // 数码管段选信号
);

wire rst=~rst_n;
wire clk_div;
wire clk_1kHz;
wire [7:0] data_i;
wire [7:0] data_o;
wire start;
wire valid;
wire status;

// 时钟分频模块
freq_division u_freq_div (
    .clk_sys(clk_sys),
    .rst(rst),

    .clk_1kHz(clk_1kHz),
    .clk_div(clk_div)
);

// 接收器模块
receiver u_receiver (
    .clk_div(clk_div),
    .rst(rst),
    .uart_in(uart_in),

    .data_i(data_i),
    .valid(valid)
);

// 控制模块
ctrl u_ctrl (
    .clk_div(clk_div),
    .rst(rst),
    .valid(valid),
    .data_i(data_i),
    .status(status),

    .data_o(data_o),
    .start(start)
);

// 发送器模块
sender u_sender (
    .clk_div(clk_div),
    .rst(rst),
    .start(start),
    .data_o(data_o),

    .status(status),
    .uart_out(uart_out)
);

// LED 显示模块
led u_led (
    .clk(clk_1kHz),
    .data0(data_o[3:0]), 
    .data1(data_o[7:4]),
    .data2(data_i[3:0]), 
    .data3(data_i[7:4]),

    .anode(anode),
    .seg(seg)
);

endmodule
