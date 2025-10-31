`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/22 21:20:55
// Design Name: 
// Module Name: ctrl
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


module ctrl(
    input clk_div,          // 16倍分频后的时钟信号
    input rst,          // 复位
    input valid,     // from receiver, 1 for valid data 0 for invalid data
    input [7:0] data_i,// 接收的数据
    input status,//from sender, 1 for idle 0 for busy

    output [7:0] data_o,// 发送的数据
    output start // 1 to send a new message
);

reg start_reg;
reg wr_en;//1 :can write
reg rd_en;//1 :can read
wire full;
wire empty;
//wire wr_rst_busy;
//wire rd_rst_busy;

wire [7:0] din;
//MSB为1，输出反码，MSB为0，输出原码
assign din[7] = data_i[7];
assign din[6:0]=(data_i[7] == 1)? ~data_i[6:0] : data_i[6:0];
assign start = start_reg;

//determine the start signal
//when the receiver has received a complete sequence and the sender is idle, we can start
always @(posedge clk_div or posedge rst)begin
        if(rst)begin
           start_reg <= 0;
        end else begin
            if(start ==0 && status==1 && rd_en==1)begin
            start_reg <= 1;
        end else begin
            start_reg <= 0;
        end
    end
end

//determine the write enable signal
//when the receiver is ready and the fifo is not full, we can write
always @(posedge clk_div or posedge rst)begin
        if(rst)begin
            wr_en <= 0;
        end else begin
            if(valid==1 && full==0 && wr_en==0)begin
            wr_en <= 1;
        end else begin
            wr_en <= 0;
        end
    end
end

//determine the read enable signal
// when the sender is idle and the fifo is not empty, we can read
always@(posedge clk_div or posedge rst)begin
        if(rst)begin
            rd_en <= 0;
        end else begin 
            if(status==1 && empty==0 && rd_en==0)begin
            rd_en <= 1;
        end else begin
            rd_en <= 0;
        end
    end
end



fifo_generator_8bit_512 u_fifo_generator_8bit_512 (
    .clk(clk_div),                  // input wire clk
    .rst(rst),                  // input wire rst
    .din(din),                  // input wire [7 : 0] din
    .wr_en(wr_en),              // input wire wr_en
    .rd_en(rd_en),              // input wire rd_en

    .dout(data_o),                // output wire [7 : 0] dout
    .full(full),                // output wire full
    .empty(empty),              // output wire empty
    .wr_rst_busy(),  // output wire wr_rst_busy
    .rd_rst_busy()  // output wire rd_rst_busy
);

endmodule
