`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 09:36:33
// Design Name: 
// Module Name: test_signal_generator
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 测试信号产生模块
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module test_signal(
    input wire sys_clk,       // 100MHz系统时钟
    input wire [1:0] testmode, // 拨码开关，用于选择测试信号频率
    input wire SW6,           // 拨码开关，用于选择外部信号
    input wire out_signal,    // 外部信号输入
    
    output wire sigin,         // 输出测试信号
    output wire led_o         // 亮外部信号，灭测试信号
    );

reg [23:0] counter=0;// 分频计数器
reg [23:0] freqhold;
reg signal = 1'b0;

always @(*) begin
    case (testmode)
        2'b00: freqhold = 24'd15999;    // 3125Hz
        2'b01: freqhold = 24'd7999;     // 6250Hz
        2'b10: freqhold = 24'd3999;     // 12500Hz
        2'b11: freqhold = 24'd999999;   // 50Hz
        default: freqhold = 24'd999999;  // 默认50Hz
    endcase
end

always @(posedge sys_clk ) begin
    if (counter >= freqhold) begin
        counter <= 24'd0;
        signal <= ~signal;
    end else begin
        counter <= counter + 1;
    end
end

assign sigin = (SW6) ? out_signal : signal;
assign led_o = SW6;
endmodule

