`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 09:46:52
// Design Name: 
// Module Name: sr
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


module sr(
    input wire clk,
    input wire rst, // reset
    input wire seq_in, // sequence input SW0

    output reg [7:0] led, // show sequence input 
    output reg [7:0] sseg, // show detection result on 7-segment display
    output reg light // 7-segment display chip select
    );

//reg judge;// show if sequence is right
initial begin
    light = 1'b1;
end

always @(posedge clk or posedge rst) begin
    if (rst) begin
        led <= 8'b0;
        sseg <= 8'b01111110;

    end else begin
        led <= {led[6:0], seq_in};
        // led <= led; 

        //10_1011
        // {led[4:0],Din} == 10011
        if ({led[4:0],seq_in}== 6'b100011) begin
            sseg <= 8'b00110000;
        end else begin
            sseg <= 8'b01111110; 
        end
    end
end
//other way to judge 
//always @* begin
    // if(led[5:0] == 6'b100011) begin
        // judge = 1'b1;
// end

endmodule

