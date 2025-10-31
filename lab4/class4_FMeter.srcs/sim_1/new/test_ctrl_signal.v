`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/09 13:43:44
// Design Name: 
// Module Name: test_ctrl_signal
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


module test_ctrl_signal;

    // input 
    reg clk_1Hz;
    reg clk_100MHz;
    //reg reset;

    // output
    wire latch;
    wire enable;
    wire clear;

    control_signal uut (
        .clk_1Hz(clk_1Hz),
        .clk_100MHz(clk_100MHz),

        .latch(latch),
        .enable(enable),
        .clear(clear)
    );


    // clock clk_1Hz
    parameter PERIOD = 1000000000;
    initial begin
        clk_1Hz = 1'b0;
        #(PERIOD/2);
        forever #(PERIOD/2) clk_1Hz = ~clk_1Hz;
    end
    //clk_100MHz
    parameter PERIOD_1ns = 10;
    initial begin
        clk_100MHz = 1'b0;
        #(PERIOD_1ns/2);
        forever #(PERIOD_1ns/2) clk_100MHz = ~clk_100MHz;
    end

    initial begin

        clk_1Hz = 0;

    end

endmodule
