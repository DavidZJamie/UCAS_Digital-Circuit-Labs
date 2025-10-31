`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/29 20:55:49
// Design Name: 
// Module Name: test_freq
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


module test_freq;

// Inputs
reg clk;
reg rst;

// Outputs
wire clk_div;
wire clk_1kHz;

// Instantiate the Unit Under Test (UUT)
freq_division uut (
    .clk(clk), 
    .rst(rst), 
    .clk_1kHz(clk_1kHz),
    .clk_div(clk_div)
);

// Clock generation
always #5 clk = ~clk; // 100MHz clock

initial begin
    // Initialize Inputs
    clk = 0;
    rst = 0;

    // Apply reset
    rst = 1;
    #20;
    rst = 0;

    // Wait for some time to observe the clk_div output
    #10000;


end
endmodule
