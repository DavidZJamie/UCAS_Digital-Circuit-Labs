`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/21 15:57:48
// Design Name: 
// Module Name: gate1_block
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


module gate1_block(
    input a,
    input b,
    input d,
    output a_o,
    output reg [1:0] e

    );
    reg [1:0] c;


    always @(a,b,d) begin
        c=a+b;
        e=c+d;
    end
    assign a_o = a;
endmodule
