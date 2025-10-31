`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/19/2016 03:37:16 PM
// Design Name: 
// Module Name: scan_led_hex_disp_top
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


module scan_led_hex_disp_top
//(   input               sys_clk,
(   
    input clk,
    input rst_n,
    input [3:0] din,
    input  [3:0] ctrl,
    output [3:0] an,
    output [7:0] sseg
);
    
//    BUFG BUFG_inst (
//    .O(clk), // 1-bit output: Clock output
//    .I(sys_clk)  // 1-bit input: Clock input
//    );
    
    wire reset;
    //assign reset = ~rst_n;
    assign reset = rst_n;
    
    wire [3:0] dp;
    assign dp = 4'b1101;
    
    reg [3:0] hex3 = 4'd0;
    reg [3:0] hex2 = 4'd0;
    reg [3:0] hex1 = 4'd0;
    reg [3:0] hex0 = 4'd0;
    
    //��ʵ���У�ͨ��4 �����뿪�أ�SW0~SW3���ֱ����4 ��LED ����ܵ���ʾ��ͨ������4 �����루SW4~SW7�����ؿ�����Ҫ��ʾ��BCD ��
    always @(posedge clk, posedge reset) begin
        if (reset)
            hex0 <= 4'd0;
        else if (ctrl[0])
            hex0 <= din;
    end
    always @(posedge clk, posedge reset) begin
        if (reset)
            hex1 <= 4'd0;
        else if (ctrl[1])
            hex1 <= din;
    end
    always @(posedge clk, posedge reset) begin
        if (reset)
            hex2 <= 4'd0;
        else if (ctrl[2])
            hex2 <= din;
    end
    always @(posedge clk, posedge reset) begin
        if (reset)
            hex3 <= 4'd0;
        else if (ctrl[3])
            hex3 <= din;
    end
//    always @* begin
//        if (ctrl[0])
//            hex0 = din;
//    end
//    always @* begin
//        if (ctrl[1])
//            hex1 = din;
//    end
//    always @* begin
//        if (ctrl[2])
//            hex2 = din;
//    end
//    always @* begin
//        if (ctrl[3])
//            hex3 = din;
//    end
    
    scan_led_hex_disp inst_scan_led_hex_disp
    (   
        .clk(clk),
        .reset(reset),
        .hex3(hex3),
        .hex2(hex2),
        .hex1(hex1),
        .hex0(hex0),
        .dp_in(dp),
        .an(an),
        .sseg(sseg)
    );
    
endmodule

