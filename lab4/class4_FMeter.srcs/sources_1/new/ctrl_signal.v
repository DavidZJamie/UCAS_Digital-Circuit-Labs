`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 09:28:14
// Design Name: 
// Module Name: ctrl_signal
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


module control_signal(
    input wire clk_1Hz,// 1Hz时钟
    input wire clk_100MHz,//系统时钟

    output reg enable=0,  // 计数使能
    output reg clear,  // 清零
    output reg latch   // 锁存
    );
reg [31:0] counter = 32'd0;
always @(posedge clk_1Hz)begin
    enable <= ~enable;
end
always @(posedge clk_100MHz)begin
    if(enable == 0)begin
        counter <= counter + 1;
    end else begin
        counter <= 0;
    end
end
always @(posedge clk_100MHz)begin
    if(counter >= 100 && counter <=200)begin
        latch <= 1;
    end else begin
        latch <= 0;
    end
end
always @(posedge clk_100MHz)begin
    if(counter >= 400 && counter <=500)begin
        clear <= 1;
    end else begin
        clear <= 0;
    end
end
endmodule




