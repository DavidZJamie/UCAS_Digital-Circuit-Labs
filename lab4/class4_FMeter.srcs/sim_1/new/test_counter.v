`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/09 14:28:28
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

//input
reg clk;
reg enable;
reg clear;
//output
wire [3:0] cnt0;
wire [3:0] cnt1;
wire [3:0] cnt2;
wire [3:0] cnt3;

counter uut (
    .clk(clk),
    .enable(enable),
    .clear(clear),
    .cnt0(cnt0),
    .cnt1(cnt1),
    .cnt2(cnt2),
    .cnt3(cnt3)
);


    // clock 10ns
    parameter PERIOD = 10;
    initial begin
        clk = 1'b0;
        #(PERIOD/2);
        forever #(PERIOD/2) clk = ~clk;
    end


initial begin
    // reset
    clear = 1;
    enable = 0;
    #20;

    clear = 0;
    enable = 1;
    #400;
    

    clear = 1;
    #10;
    clear = 0;
    #200;
    
    enable = 0;
    #100;

    enable = 1;

end
endmodule
