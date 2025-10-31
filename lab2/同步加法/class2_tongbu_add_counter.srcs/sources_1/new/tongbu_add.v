`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/23 21:43:07
// Design Name: 
// Module Name: tongbu_add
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


module tongbu_add (
    input clk,        //input clock
    input rst,        //reset 
    input [3:0] enable,     
    output [3:0] cnt  
);
reg [3:0] cnt_reg;

always @(posedge clk or posedge rst) begin
     if (rst) begin
        cnt_reg <= 4'b0000;     //rst=1 count=0
    end else if(enable) begin
        cnt_reg[0]<=~cnt_reg[0];
        cnt_reg[1]<=cnt_reg[0] ? ~cnt_reg[1] : cnt_reg[1];  // cnt[0]turn,cnt[1] turn
        cnt_reg[2]<=(cnt_reg[0] && cnt_reg[1]) ? ~cnt_reg[2] : cnt_reg[2]; // cnt[0] and cnt[1]turn,cnt[2]turn
        cnt_reg[3]<=(cnt_reg[0] && cnt_reg[1] && cnt_reg[2]) ? ~cnt_reg[3] : cnt_reg[3]; //cnt[0],cnt[1] and cnt[2]turn,cnt[3]turn
    end
end

assign cnt = cnt_reg;

endmodule
