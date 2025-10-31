`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/26 14:29:59
// Design Name: 
// Module Name: test1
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


module tb_tongbu_sub;
    reg clk;
    reg rst;
    reg [3:0] enable;
    wire [3:0] cnt;
    
    tongbu_sub test (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .cnt(cnt)
    );
    //creat a clk for 10ns
    parameter PERIOD = 10;
    initial begin
        clk = 0;
        forever #(PERIOD/2) clk = ~clk;
    end

//begin test
    initial begin

        rst = 0;    //not reset
        enable = 0; //not enable

        #20;

        rst = 1;//reset
        #10;
        rst = 0;  //not reset
        #10;

        enable = 1;//begin to cnt
        #50;

        enable = 0;//stop cnt
        #20;

        rst = 1;//reset cnt to 0
        #10;
        rst = 0;//not reset
        #10;


        enable = 1;//begin to cnt
        #40;

        $finish;
    end
endmodule
