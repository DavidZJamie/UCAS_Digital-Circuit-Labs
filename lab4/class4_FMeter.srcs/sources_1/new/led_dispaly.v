`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 09:30:50
// Design Name: 
// Module Name: led_dispaly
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


module led_dispaly(
    input wire clk_1kHz,// 1kHz时钟信号
    input wire [3:0] cnt0,
    input wire [3:0] cnt1,
    input wire [3:0] cnt2,
    input wire [3:0] cnt3,

    output reg [3:0] anode=4'd0,// 数码管位选信号
    output reg [6:0] seg=7'd0// 数码管段选信号
    );

reg [3:0] digit=4'd0;                   // 当前显示的数字
reg [1:0] scan_state=4'd0;              // 扫描状态寄存器

// 数码管段选信号的译码
always @(digit) begin
    case (digit)
        4'd0: seg = 7'b1111110;
        4'd1: seg = 7'b0110000;
        4'd2: seg = 7'b1101101;
        4'd3: seg = 7'b1111001;
        4'd4: seg = 7'b0110011;
        4'd5: seg = 7'b1011011;
        4'd6: seg = 7'b1011111;
        4'd7: seg = 7'b1110000;
        4'd8: seg = 7'b1111111;
        4'd9: seg = 7'b1111011;
        default: seg = 7'b1111110;
    endcase
end

// 扫描状态机
always @(posedge clk_1kHz ) begin
            scan_state <= scan_state + 1;
        end

always @(*) begin
    case (scan_state)
        2'b00: begin
            anode = 4'b0001;
            digit = cnt0;    // 个位
        end
        2'b01: begin
            anode = 4'b0010;
            digit = cnt1;    // 十位
        end
        2'b10: begin
            anode = 4'b0100;
            digit = cnt2;   // 百位
        end
        2'b11: begin
            anode = 4'b1000;
            digit = cnt3;  // 千位
        end
        default: begin
            anode = 4'b1111;
            digit = 4'b0000;
        end
    endcase
end
endmodule



