`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/24 10:36:07
// Design Name: 
// Module Name: test2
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


module test2;

//Inputs
    reg a;
    reg b;
    reg d;
//Outputs
    wire a_o;
    wire [1:0] e;

    gate1_block gate1_t (
        .a(a), 
        .b(b), 
        .d(d), 
        .a_o(a_o), 
        .e(e)
    );

    initial begin
        a=0;
        b=0;
        d=0;

        #20;
        a=0; b=0; d=1; #10;
        a=0; b=1; d=1; #10;
        a=1; b=1; d=1; #10;
        a=1; b=1; d=0; #10;
        a=1; b=0; d=0; #10;
        a=1; b=1; d=0; #10;
        a=1; b=1; d=1; #10;
        a=0; b=1; d=1; #10;

        $finish;
    end
      
endmodule