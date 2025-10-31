`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/16 10:07:37
// Design Name: 
// Module Name: test_FM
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


module test_FM;

// input
reg sys_clk;
//reg rst_n;
reg signal_in;
reg SW7;

// output
wire led;
wire [3:0] anode;
wire [6:0] seg;

FM uut (
    .sys_clk(sys_clk),
    //.rst_n(rst_n),
    .signal_in(signal_in),
    .SW7(SW7),

    .led(led),
    .anode(anode),
    .seg(seg)
);

// 时钟生成
initial begin
    sys_clk = 0;
    forever #0.5 sys_clk = ~sys_clk; // 100MHz时钟周期�?10ns
end

// 测试�?�?
initial begin

    //rst_n = 0;
    signal_in = 0;
    SW7 = 0;


    #100;
    //rst_n = 1;

    #100;
    signal_in = 1;
    #10;
    signal_in = 0;
    #10;
    signal_in = 1;
    #10;
    signal_in = 0;

    #100;
    SW7 = 1;

    #100;
    signal_in = 1;
    #10;
    signal_in = 0;
    #10;
    signal_in = 1;
    #10;
    signal_in = 0;

    // 结束仿真
    #1000;
    $finish;
end
endmodule
