`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/26 16:56:50
// Design Name: 
// Module Name: test1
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


module tb_yibu_sub;

    reg clk;
    reg rst;
    reg enable;
    wire [3:0] cnt;

yibu_sub test (
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .cnt(cnt)
);

//creat a clk for 10ns
parameter PERIOD = 10;
initial begin
    clk = 0;
    # (PERIOD/2);
    forever #(PERIOD/2) clk = ~clk;
end

//begin test
integer n;
initial begin
    rst = 0;
    for(n =0; n <10; n =n+1) begin
        # (PERIOD*8)
        rst = ~rst;
    end
    end

integer i;
initial begin
    enable = 0;
    # (PERIOD/2);
    for(i =0; i <10; i =i+1) begin
        # (PERIOD*10)
        enable = ~enable;
    end
end

endmodule
