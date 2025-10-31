`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/01 20:05:56
// Design Name: 
// Module Name: led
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


module led(
    //input wire clk,
    //input wire rst, // reset
    input wire [7:0] seq_in, // sequence input
    input wire [2:0] state, // current state
    //input wire [3:0] judge, // show if sequence is right

    output reg [10:0] led, // LED output
    output reg [7:0] sseg,
    output reg light//open or close the light
    );

reg judge;

initial begin
    light = 1'b1;//open
end


always @(*) begin

    led[7:0] = seq_in;
    led[10:8] = state;
end

always @(*) begin
    if (state == 3'b110) begin
        judge = 1'b1;
    end else begin
        judge = 1'b0;
    end
end

always @(*) begin
	case (judge)
		1'b0: sseg [7:0] = 8'b01111110;
        1'b1: sseg [7:0] = 8'b00110000;
        default: sseg[7:0] = 8'b00000001;//wrong
	endcase
end
endmodule
