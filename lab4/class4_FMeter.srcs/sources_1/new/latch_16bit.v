`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 09:33:43
// Design Name: 
// Module Name: latch_16bit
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


module latch_16bit (
    input wire [3:0] cnt0_in,// 输入的16位计数结果
    input wire [3:0] cnt1_in,
    input wire [3:0] cnt2_in,
    input wire [3:0] cnt3_in,
    input wire latch,           // 锁存信号
    
    output reg [3:0] cnt0,  // 锁存的16位计数结果
    output reg [3:0] cnt1,
    output reg [3:0] cnt2,
    output reg [3:0] cnt3
);

always @(posedge latch ) begin
        cnt0 <= cnt0_in;    //锁存输入数据
        cnt1 <= cnt1_in;
        cnt2 <= cnt2_in;
        cnt3 <= cnt3_in;
end

endmodule

