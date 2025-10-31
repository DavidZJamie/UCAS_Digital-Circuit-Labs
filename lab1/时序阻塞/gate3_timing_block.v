`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/21 23:11:15
// Design Name: 
// Module Name: gate3_timing_block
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



module gate3_timing_block(
    input clk,
    input a,
    input b,
    input d,
    output a_o,
    output reg [1:0] e
    );

    reg [1:0] c;

    always @(posedge clk) begin
        c=a+b;
        e=c+d;
    end
    assign a_o = a;
endmodule