`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/26 11:14:48
// Design Name: 
// Module Name: tongbu_sub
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


module tongbu_sub (
    input clk,        // clock
    input rst,        // reset
    input [3:0] enable,     
    output [3:0] cnt  // sub cnt
);
reg [3:0] cnt_reg;

always @(posedge clk or posedge rst) begin
    // rst = 1, cnt = 0
    if (rst) begin
        cnt_reg<= 4'b1111;
    end else if(enable) begin
        cnt_reg[0]<=~cnt_reg[0];
        cnt_reg[1]<=cnt_reg[0] ? cnt_reg[1] : ~cnt_reg[1];  // cnt[0]turn,cnt[1] turn
        cnt_reg[2]<=(cnt_reg[0] || cnt_reg[1]) ? cnt_reg[2] : ~cnt_reg[2]; // cnt[0] and cnt[1]turn,cnt[2]turn
        cnt_reg[3]<=(cnt_reg[0] || cnt_reg[1] || cnt_reg[2]) ? cnt_reg[3] : ~cnt_reg[3]; //cnt[0],cnt[1] and cnt[2]turn,cnt[3]turn
    end
end

assign cnt = cnt_reg;

endmodule