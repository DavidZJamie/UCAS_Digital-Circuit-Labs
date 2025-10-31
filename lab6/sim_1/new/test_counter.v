`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/09 09:33:06
// Design Name: 
// Module Name: test_counter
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


module test_counter;

// Inputs
reg clk;
reg rst;
reg cnt_en;

// Outputs
wire cnt_finish;
wire [3:0] cnt0;
wire [3:0] cnt1;
wire [3:0] cnt2;
wire [3:0] cnt3;

counter uut (
    .clk(clk), 
    .rst(rst), 
    .cnt_en(cnt_en), 
    .cnt_finish(cnt_finish), 

    .cnt0(cnt0), 
    .cnt1(cnt1), 
    .cnt2(cnt2), 
    .cnt3(cnt3)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 0;
    cnt_en = 0;

    rst = 1;
    #10;
    rst = 0;
    #10;

    cnt_en = 1;
    #200;

    cnt_en = 0;
    #50;

    cnt_en = 1;
    #500;

end

endmodule
