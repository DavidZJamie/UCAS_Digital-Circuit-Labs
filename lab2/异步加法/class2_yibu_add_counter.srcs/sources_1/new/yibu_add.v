`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/23 21:44:27
// Design Name: 
// Module Name: yibu_add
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


module yibu_add(
    input clk,      //clock
    input rst,      //reset
    input [3:0] enable,     //enable
    output [3:0] cnt  //count
);
reg [3:0] cnt_reg;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        cnt_reg[0] <= 1'b0;     //rst=1 count=0
    end else if(enable) begin
        cnt_reg[0]<=~cnt_reg[0];
    end
end
always @(posedge ~cnt_reg[0] or posedge rst) begin
    if (rst) begin
        cnt_reg[1] <= 1'b0;     //rst=1 count=0
    end else if(enable) begin
        cnt_reg[1]<=~cnt_reg[1];  // cnt[0]turn,cnt[1] turn
    end
end
always @(posedge ~cnt_reg[1] or posedge rst) begin
    if (rst) begin
        cnt_reg[2] <= 1'b0;     //rst=1 count=0
    end else if(enable) begin
        cnt_reg[2]<=~cnt_reg[2]; // cnt[0] and cnt[1]turn,cnt[2]turn
    end
end
always @(posedge ~cnt_reg[2] or posedge rst) begin
    if (rst) begin
        cnt_reg[3] <= 1'b0;     //rst=1 count=0
    end else if(enable) begin
        cnt_reg[3]<=~cnt_reg[3]; //cnt[0],cnt[1] and cnt[2]turn,cnt[3]turn
    end
end
assign cnt = cnt_reg;
endmodule
