`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 09:23:04
// Design Name: 
// Module Name: frequency_range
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


module frequency_range(
    input wire SW7,          // 拨码开关，用于选择量程
    input wire signal_in,    // 输入信号

    output wire led,      //亮表示高频档，灭表示低频档
    output wire signal_out    // 输出信号
    );

reg [2:0] counter=3'd0;           // 计数器
reg signal_10 = 0;//10分频信号

always @(posedge signal_in)begin
    if(counter == 5)begin
        counter <= 1;
    end else
    begin
        counter <= counter + 1; 
    end
end

always @(posedge signal_in)begin
    if(counter == 5)begin
        signal_10 <= ~signal_10;
    end else
    begin
        signal_10 <= signal_10;
    end
end

assign signal_out = (SW7) ? signal_10 : signal_in;
assign led = SW7;

endmodule
