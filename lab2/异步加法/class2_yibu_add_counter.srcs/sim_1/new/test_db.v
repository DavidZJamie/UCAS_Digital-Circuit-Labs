`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/26 10:04:07
// Design Name: 
// Module Name: test_db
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


module test_db;
    reg clk;
    reg sw;

    wire db;

    db_fsm uut(
    .clk(clk),
    .sw(sw),
    .db(db)
);

    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    initial begin
        // 初始化信号
        sw = 0;
        
        // 等待一段时间
        #100;
        
        // 模拟开关按下
        sw = 1;
        #200000; // 持续 2ms
        
        // 模拟开关松开
        sw = 0;
        #200000; // 持续 2ms
        
        // 模拟开关按下
        sw = 1;
        #200000; // 持续 2ms
        
        // 模拟开关松开
        sw = 0;
        #200000; // 持续 2ms
        
        // 结束仿真
        $stop;
    end

endmodule
