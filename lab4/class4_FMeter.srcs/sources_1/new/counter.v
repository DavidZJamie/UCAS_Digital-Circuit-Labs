`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 09:29:29
// Design Name: 
// Module Name: counter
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


module counter(
    input wire clk,          // 待测信号（外部输入信号或其10分频信号）
    input wire enable,
    input wire clear,
    
    output reg [3:0] cnt0,
    output reg [3:0] cnt1,
    output reg [3:0] cnt2,
    output reg [3:0] cnt3
    );

always @(posedge clk or posedge clear) begin
    if (clear) begin
        cnt0 <= 4'd0;     //clear=1 count=0
    end else if(enable) begin
        if( cnt0 == 4'd9)
            cnt0 <= 4'd0;
        else
            cnt0<=cnt0+1;
    end
end

always @(posedge clk or posedge clear) begin
    if (clear) begin
        cnt1 <= 4'b0;     //clear=1 count=0
    end else if(enable==1 && cnt0 == 4'd9) begin
        if( cnt1 == 4'd9)
            cnt1 <= 4'd0;
        else
            cnt1 <= cnt1+1;
        end
end

always @(posedge clk or posedge clear) begin
    if (clear) begin
        cnt2 <= 4'b0;     //clear=1 count=0
    end else if(enable==1 && cnt0 == 4'd9 && cnt1 == 4'd9) begin
        if( cnt2 == 4'd9)
            cnt2 <= 4'd0;
        else
            cnt2 <= cnt2+1;
        end
end

always @(posedge clk or posedge clear) begin
    if (clear) begin
        cnt3 <= 4'b0;     //clear=1 count=0
    end else if(enable==1 && cnt0 == 4'd9 & cnt1 == 4'd9 & cnt2== 4'd9) begin
        if( cnt3 == 4'd9)
            cnt3 <= 4'd0;
        else
            cnt3 <= cnt3+1;
        end
end

endmodule
