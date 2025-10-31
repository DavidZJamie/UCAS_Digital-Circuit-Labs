`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/22 19:30:03
// Design Name: 
// Module Name: receiver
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


module receiver(
    input clk_div,
    input rst,
    input uart_in,//receiving data

    output reg [7:0] data_i = 8'd0,//received data
    output reg valid = 0//show whether we have received the complete sequence
    );

reg state = 0; //0 for idle,1 for ready to receive
reg [3:0] cnt_data = 4'd0; // 0 for start bit, 1-8 for data, 9 for stop bit
reg [3:0] cnt_clk = 4'd0; // 每16个时钟周期一个比特周期，处理一次
reg [2:0] cnt_sample = 3'd0; //choose the center of the bit period
//determine the state
always @(posedge clk_div) begin
    if (uart_in==0) begin//start
        if (state==0 && cnt_sample==7) begin
            state <= 1; // ready to receive
        end 
        cnt_sample <= cnt_sample + 1;
    end else begin
        if (cnt_data==9) begin//receive the last stop bit
            state <= 0; // stop
        end
    end
end

//receive data
always @(posedge clk_div )begin
    if(state==1)begin
        if(cnt_clk==15)begin
            if(cnt_data==9) begin//receive the last stop bit，lock the data
                cnt_data <= 0;
                data_i [7:0] <= data_i[7:0];
            end else if (cnt_data==8) begin//receive the last data
                cnt_data <= cnt_data + 1;
                data_i [7:0] <= data_i[7:0];
            end else begin
                cnt_data <= cnt_data + 1;
                //data_i [7:0] <= {data_i[6:0],uart_in};//左移，数据高低位相反了
                data_i [7:0] <= {uart_in,data_i[7:1]};//右移
            end
        end
        cnt_clk <= cnt_clk + 1;
    end else begin
        cnt_data <= 0;
        cnt_clk <= 0;
    end
end

always @(posedge clk_div or posedge rst)begin
    if(rst)begin
        valid <= 0;
    end else begin
        if(cnt_data== 9 && valid== 0)begin
            valid <= 1;
        end else begin
            valid <= 0;
        end
    end
end

endmodule
