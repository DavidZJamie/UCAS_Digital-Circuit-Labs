`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/09 10:47:36
// Design Name: 
// Module Name: test_sys_clk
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


module test_sys_clk;
    // input
    reg clk_100MHz;
    //reg reset;

    // output
    wire clk_1Hz;
    wire clk_1kHz;

    system_clock uut (
        .clk_100MHz(clk_100MHz),
        //.reset(reset),
        .clk_1Hz(clk_1Hz),
        .clk_1kHz(clk_1kHz)
    );

    //10ns for  100MHz 0.001ns for 1000000MHz to 10MHz
    initial begin
        clk_100MHz = 0;
        forever #5 clk_100MHz = ~clk_100MHz; 
    end

    initial begin

        // reset = 1;
        // #20;
        // reset = 0;

        #1000000000; // max 1000ns

        $finish;
    end


endmodule
