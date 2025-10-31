`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/21 15:58:18
// Design Name: 
// Module Name: gate2_non_block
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


module gate2_non_block(
    input clk,
    input a,
    input b,
    input d,
    output a_o,
    output reg [1:0] e
    );

    reg [1:0] c;

    always @(posedge clk) begin
        c<=a+b;
        e<=c+d;
    end
    assign a_o = a;
endmodule