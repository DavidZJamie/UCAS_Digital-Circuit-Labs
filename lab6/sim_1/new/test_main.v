`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/04 16:29:24
// Design Name: 
// Module Name: test_main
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


module test_main;
// input signals
reg clk_sys;
reg rst_n;
reg uart_in;

// output signals
wire uart_out;
wire [3:0] anode;
wire [6:0] seg;

main uut (
    .clk_sys(clk_sys),
    .rst_n(rst_n),
    .uart_in(uart_in),

    .uart_out(uart_out),
    .anode(anode),
    .seg(seg)
);

always #5 clk_sys = ~clk_sys;

initial begin
    clk_sys = 0;
    rst_n = 0;
    uart_in = 1;
    #20;
    rst_n = 1;

    // UART input
    #100;
    uart_in = 0;// 起始�?
    #104167;
    uart_in = 1; 
    #104167;
    uart_in = 0;
    #104167;
    uart_in = 0;
    #104167;
    uart_in = 0;
    #104167;
    uart_in = 0;
    #104167;
    uart_in = 1;
    #104167;
    uart_in = 0;
    #104167;
    uart_in = 1;
    #104167;
    uart_in = 1; // 停止�?


end





endmodule
