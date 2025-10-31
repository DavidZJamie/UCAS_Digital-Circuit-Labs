`timescale 1ns / 1ps

module counter(
    input clk,  // 16倍分频时钟
    input rst,  // 复位
    input cnt_en,//计数允许信号

    output reg [3:0]cnt0 = 0,
    output reg [3:0]cnt1 = 0,
    output reg [3:0]cnt2 = 0,
    output reg [3:0]cnt3 = 0,
    output reg cnt_finish = 0
    );

always@(posedge clk or posedge rst)begin
    if(rst)begin
        cnt0 <= 0; cnt1 <= 0; cnt2 <= 0; cnt3 <= 0;
        cnt_finish <= 0;
    end else begin
        if(cnt_en == 1 && cnt_finish == 0)begin//开始计数
            if(cnt0 == 9 && cnt1 == 9 && cnt2 == 9 && cnt3 == 9) begin
                cnt0 <= 0; cnt1 <= 0; cnt2 <= 0; cnt3 <= 0;
            end else begin
                if(cnt0 == 9 && cnt1 == 9 && cnt2 == 9) begin
                    cnt0 <= 0; cnt1 <= 0; cnt2 <= 0;
                    cnt3 <= cnt3 + 1;
                end else begin
                    if(cnt0 == 9 && cnt1 == 9) begin
                        cnt0 <= 0; cnt1 <= 0;
                        cnt2 <= cnt2 + 1;
                    end else begin
                        if(cnt0 == 9) begin
                            cnt0 <= 0;
                            cnt1 <= cnt1 + 1;
                        end else begin
                            cnt0 <= cnt0 + 1;
                        end
                    end
                end
            end
        cnt_finish <= 1;//计数完成
        end else begin
            cnt_finish <= 0;
        end
    end
end
endmodule


//分开写有问题 计数不同步
// always @(posedge clk or posedge rst) begin
//     if (rst) begin
//         cnt0 <= 4'd0;     //rst=1 count=0
//     end else if(cnt_en==1 && cnt_finish == 0) begin
//             if( cnt0 == 4'd9) begin
//                 cnt0 <= 4'd0;
//             end else begin
//                 cnt0<=cnt0+1;
//             end
//             cnt_finish = 1;
//         end else begin
//         cnt_finish = 0;
//     end
// end
// always @(posedge clk or posedge rst) begin
//     if (rst) begin
//         cnt1 <= 4'b0;     //rst=1 count=0
//     end else if(cnt_en==1 && cnt0 == 4'd9 && cnt_finish == 0) begin
//         if( cnt1 == 4'd9)
//             cnt1 <= 4'd0;
//         else
//             cnt1 <= cnt1+1;
//         end
// end
// always @(posedge clk or posedge rst) begin
//     if (rst) begin
//         cnt2 <= 4'b0;     //rst=1 count=0
//     end else if(cnt_en==1 && cnt0 == 4'd9 && cnt1 == 4'd9 && cnt_finish == 0) begin
//         if( cnt2 == 4'd9)
//             cnt2 <= 4'd0;
//         else
//             cnt2 <= cnt2+1;
//         end
// end
// always @(posedge clk or posedge rst) begin
//     if (rst) begin
//         cnt3 <= 4'b0;     //rst=1 count=0
//     end else if(cnt_en==1 && cnt0 == 4'd9 & cnt1 == 4'd9 & cnt2== 4'd9 && cnt_finish == 0) begin
//         if( cnt3 == 4'd9)
//             cnt3 <= 4'd0;
//         else
//             cnt3 <= cnt3+1;
//         end
// end

