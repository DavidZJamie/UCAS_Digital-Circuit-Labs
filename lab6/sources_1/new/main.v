`timescale 1ns / 1ps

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
wire [3:0] cnt0;
wire [3:0] cnt1;
wire [3:0] cnt2;
wire [3:0] cnt3;
wire cnt_finish;
wire cnt_en;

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

//计数器模块
counter u_counter (
    .clk(clk_div),
    .rst(rst),
    .cnt_en(cnt_en),

    .cnt0(cnt0),
    .cnt1(cnt1),
    .cnt2(cnt2),
    .cnt3(cnt3),
    .cnt_finish(cnt_finish)
);

// 控制模块
ctrl u_ctrl (
    .clk_div(clk_div),
    .rst(rst),
    .valid(valid),
    .data_i(data_i),
    .status(status),
    .cnt0(cnt0),
    .cnt1(cnt1),
    .cnt2(cnt2),
    .cnt3(cnt3),
    .cnt_finish(cnt_finish),

    .cnt_en(cnt_en),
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
    .data0(cnt0), 
    .data1(cnt1),
    .data2(cnt2), 
    .data3(cnt3),

    .anode(anode),
    .seg(seg)
);

endmodule
