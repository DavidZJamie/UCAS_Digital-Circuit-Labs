`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/22 21:18:24
// Design Name: 
// Module Name: sender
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


module sender(
    input wire clk_div,          
    input wire rst,          // 复位
    input wire start,     // ctrl的使能开始信号
    input wire [7:0] data_o,// 发送的数据

    output reg status =1,// 1 for idle 0 for busy
    output reg uart_out = 1
    );

reg [3:0] clk_cnt = 4'd0; // 每16个时钟周期一个比特周期，处理一次
reg [3:0] data_cnt = 4'd0; // 0 for start bit, 1-8 for data, 9 for stop bit

//determine the status
always @(posedge clk_div or posedge rst)begin
    if(rst)begin
        status <= 1;
    end else begin
        if(start==1)begin
            status <= 0;
        end else if(data_cnt==9 && clk_cnt==15)begin
            status <= 1;
        end
    end
end

//send data 优化后
always @(posedge clk_div )begin
    if(status==0)begin
        if(clk_cnt==15)begin
            if(data_cnt==9) begin//received the last data
                uart_out <= 1;//stop bit
                data_cnt <= 0;
            end else begin
                uart_out <= data_o[data_cnt-1];
                data_cnt <= data_cnt + 1;
            end
            clk_cnt <= clk_cnt + 1;
        end else begin if (data_cnt==0) begin
                uart_out <= 0;//start bit
                data_cnt <= data_cnt + 1;
                clk_cnt <=0;//开始计数
            end else begin
            clk_cnt <= clk_cnt + 1;
            end
        end 
    end else begin
        uart_out <= 1;
    end
end


// //send data 有问题，误差较大
// always @(posedge clk_div )begin
//     if(status==0)begin
//         if(clk_cnt==15)begin
//             if(data_cnt==0) begin//receive the last data
//                 uart_out <= 0;//start bit
//                 data_cnt <= data_cnt + 1;
//             end else if (data_cnt==9) begin
//                 uart_out <= 1;
//                 data_cnt <= 0;
//             end else begin
//                 uart_out <= data_o[data_cnt-1];//先发送最低位
//                 data_cnt <= data_cnt + 1;
//             end//uart_out有不定态，debugged
//         end
//         clk_cnt <= clk_cnt + 1;
//     end 
// end

endmodule
