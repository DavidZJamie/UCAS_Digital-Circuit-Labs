`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/21 23:09:06
// Design Name: 
// Module Name: test3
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


module test3();
    reg clk;
    reg a_t;
    reg b_t;
    reg d_t;
    wire [1:0] e_t;

    parameter PERIOD = 12;

    initial begin
        clk = 1'b0;
        #(PERIOD/2);
        forever #(PERIOD/2) clk = ~clk;
    end

    assign clk_t = clk;

    integer delay1_a,delay2_a,k_a;
    initial begin
        #10 a_t=0;
        for (k_a = 0;k_a<200;k_a=k_a+1) begin
            delay1_a=(PERIOD/3)*({$random} % 3);
            delay2_a=(PERIOD/3)*({$random} % 3);
            #delay1_a a_t=1;
            #delay2_a a_t=0;
        end
    end

    integer delay1_b,delay2_b,k_b;
    initial begin
        #10 b_t=0;
        for (k_b = 0;k_b<200;k_b=k_b+1) begin
            delay1_b=(PERIOD/3)*({$random} % 5);
            delay2_b=(PERIOD/3)*({$random} % 5);
            #delay1_b b_t=1;
            #delay2_b b_t=0;
        end
    end
    
    integer delay1_d,delay2_d,k_d;
    initial begin
        #10 d_t=0;
        for (k_d = 0;k_d<200;k_d=k_d+1) begin
            delay1_d=(PERIOD/3)*({$random} % 6);
            delay2_d=(PERIOD/3)*({$random} % 6);
            #delay1_d d_t=1;
            #delay2_d d_t=0;
        end
    end

    gate3_timing_block gate3_t (
        .clk(clk_t),
        .a(a_t),
        .b(b_t),
        .d(d_t),
        .a_o(a_o_t),
        .e(e_t)
    );
endmodule
