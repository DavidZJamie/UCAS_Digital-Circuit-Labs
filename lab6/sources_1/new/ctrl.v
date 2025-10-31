`timescale 1ns / 1ps

module ctrl(
    input clk_div,          // 16倍分频后的时钟信号
    input rst,          // 复位
    input valid,     // from receiver, 1 for valid data 0 for invalid data
    input [7:0] data_i,// 接收的数据
    input status,//from sender, 1 for idle 0 for busy
    input [3:0]cnt0,//计数器数据
    input [3:0]cnt1,
    input [3:0]cnt2,
    input [3:0]cnt3,
    input cnt_finish,//1 for counter has finished

    output reg cnt_en = 0,//1 for enable counter
    output [7:0] data_o,// 发送的数据
    output start // 1 to send a new message
);

reg start_reg;
reg wr_en=0;//1 :can write
reg rd_en=0;//1 :can read
wire full;
wire empty;
//wire wr_rst_busy;
//wire rd_rst_busy;

//目标序列6023iaming
//ASCII 36 30 32 33 69 61 6D 69 6E 67
localparam[3:0]
    S0 = 4'b0000,
    S1 = 4'b0001,
    S2 = 4'b0010,
    S3 = 4'b0011,
    S4 = 4'b0100,
    S5 = 4'b0101,
    S6 = 4'b0110,
    S7 = 4'b0111,
    S8 = 4'b1000,
    S9 = 4'b1001,
    S10 = 4'b1010;

reg [3:0] current_state=S0;
always @(posedge clk_div or posedge rst) begin
    if (rst) begin//rst=0 for reset
        current_state <= S0;
        cnt_en <= 0;
    end else begin
        cnt_en <= 0;
        if (valid==1) begin
            case (current_state)
                S0: if (data_i == 8'h36) current_state <= S1;
                S1: if (data_i == 8'h30) current_state <= S2; else if (data_i == 8'h36) current_state <= S1; else current_state <= S0;
                S2: if (data_i == 8'h32) current_state <= S3; else if (data_i == 8'h36) current_state <= S1; else current_state <= S0;
                S3: if (data_i == 8'h33) current_state <= S4; else if (data_i == 8'h36) current_state <= S1; else current_state <= S0;
                S4: if (data_i == 8'h69) current_state <= S5; else if (data_i == 8'h36) current_state <= S1; else current_state <= S0;
                S5: if (data_i == 8'h61) current_state <= S6; else if (data_i == 8'h36) current_state <= S1; else current_state <= S0;
                S6: if (data_i == 8'h6D) current_state <= S7; else if (data_i == 8'h36) current_state <= S1; else current_state <= S0;
                S7: if (data_i == 8'h69) current_state <= S8; else if (data_i == 8'h36) current_state <= S1; else current_state <= S0;
                S8: if (data_i == 8'h6E) current_state <= S9; else if (data_i == 8'h36) current_state <= S1; else current_state <= S0;
                S9: begin if (data_i == 8'h67) begin
                        current_state <= S10;
                        cnt_en <= cnt_en+1;
                    end else if (data_i == 8'h36) current_state <= S1; else current_state <= S0;
                end
                S10: if (data_i == 8'h36) current_state <= S1; else current_state <= S0;
                default: current_state = S0;
            endcase
        end
    end
end

//发送数据
reg [7:0] din = 8'b0;
reg [1:0] din_state = 2'b0;
reg cnt0_delay = 0;
reg cnt1_delay = 0;
reg cnt2_delay = 0;
reg cnt3_delay = 0;
always @(posedge clk_div or posedge rst) begin
    if(rst)begin
        din <= 8'b0;
        din_state <= 2'b0;
        cnt0_delay <= 0;
        cnt1_delay <= 0;
        cnt2_delay <= 0;
        cnt3_delay <= 0;
    end else begin 
        if(wr_en == 1)begin
            case(din_state)
                0:begin
                    din <= {4'b0011,cnt3};
                    if (cnt3_delay==0) begin
                        cnt3_delay <= 1;
                    end else begin
                        din_state <= din_state+1;
                        cnt3_delay <= 0;
                    end
                end
                1:begin
                    din <= {4'b0011,cnt2};
                    if (cnt2_delay==0) begin
                        cnt2_delay <= 1;
                    end else begin
                        din_state <= din_state+1;
                        cnt2_delay <= 0;
                    end
                end
                2:begin
                    din <= {4'b0011,cnt1};
                    if (cnt1_delay==0) begin
                        cnt1_delay <= 1;
                    end else begin
                        din_state <= din_state+1;
                        cnt1_delay <= 0;
                    end
                end
                3:begin
                    din <= {4'b0011,cnt0};
                    if (cnt0_delay==0) begin
                        cnt0_delay <= 1;
                    end else begin
                        din_state <= din_state+1;
                        cnt0_delay <= 0;
                    end
                end
            endcase
        end else begin
            din_state <= 2'b00;
        end
    end
end

//determine the write enable signal
//when the counter is done and the fifo is not full, we can write
always @(posedge clk_div or posedge rst)begin
        if(rst)begin
            wr_en <= 0;
        end else begin
            if(cnt_finish==1 && full==0)begin
            wr_en <= 1;
        end else if(full==1 || (din_state==3 && cnt0_delay==1))begin
            wr_en <= 0;
        end
    end
end
//determine the start signal
//when the receiver has received a complete sequence and the sender is idle, we can start
assign start = start_reg;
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

//导致发送与显示延时，写到了状态机中
// //determine the counter enable signal
// //when received a complete sequence and the current state is S10, we can count
// always @(posedge clk_div or posedge rst) begin
//     if(rst)begin
//         cnt_en <= 0;
//     end else
//     begin
//         if(valid == 1 && cnt_en == 0 && current_state == S10)begin
//             cnt_en <= 1;
//         end else begin
//             cnt_en <= 0;
//         end
//     end
// end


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
