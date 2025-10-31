`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 09:25:22
// Design Name: 
// Module Name: sys_clock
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


module system_clock (
    input wire clk_100MHz,//系统时钟

    output reg clk_1Hz=0,
    output reg clk_1kHz=0
);

reg [26:0] counter_1Hz=27'd0;
reg [16:0] counter_1kHz=17'd0;

always @(posedge clk_100MHz ) begin
    if (counter_1Hz == 27'd49999999) begin
        counter_1Hz <= 27'd0;
        clk_1Hz <= ~clk_1Hz;
    end else begin
        counter_1Hz <= counter_1Hz + 1;
    end
end

always @(posedge clk_100MHz ) begin
    if (counter_1kHz == 17'd49999) begin
        counter_1kHz <= 17'd0;
        clk_1kHz <= ~clk_1kHz;
    end else begin
        counter_1kHz <= counter_1kHz + 1;
    end
end
endmodule
