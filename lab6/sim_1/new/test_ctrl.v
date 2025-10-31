`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/30 11:20:41
// Design Name: 
// Module Name: test_ctrl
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


module test_ctrl;
// Inputs
reg clk;
reg rst;
reg valid;
reg [7:0] data_i;
reg status;
reg [3:0] cnt0;
reg [3:0] cnt1;
reg [3:0] cnt2;
reg [3:0] cnt3;
reg cnt_finish;

// Outputs
wire cnt_en;
wire [7:0] data_o;
wire start;

ctrl uut (
    .clk(clk),
    .rst(rst),
    .valid(valid),
    .data_i(data_i),
    .status(status),
    .cnt0(cnt0),
    .cnt1(cnt1),
    .cnt2(cnt2),
    .cnt3(cnt3),
    .cnt_finish(cnt_finish),

    .cnt_en(cnt_en),
    .data_o(data_o),
    .start(start)
);

always #5 clk = ~clk;

initial begin
    // Initialize
    clk = 0;
    rst = 0;
    valid = 0;
    data_i = 0;
    status = 0;
    cnt0 = 4'b0010;
    cnt1 = 4'b0010;
    cnt2 = 4'b0010;
    cnt3 = 4'b0010;
    cnt_finish = 0;
    rst = 1;
    #20;
    rst = 0;

    #100;
    valid = 1;
    status = 1;
    data_i = 8'h36; // S1
    #300;
    data_i = 8'h30; // S2
    #300;
    data_i = 8'h32; // S3
    #300;
    data_i = 8'h33; // S4
    #300;
    data_i = 8'h69; // S5
    #300;
    data_i = 8'h61; // S6
    #300;
    data_i = 8'h6D; // S7
    #300;
    data_i = 8'h69; // S8
    #300;
    data_i = 8'h6E; // S9
    #300;
    data_i = 8'h67; // S10
    #100;


    #100;
end


endmodule
