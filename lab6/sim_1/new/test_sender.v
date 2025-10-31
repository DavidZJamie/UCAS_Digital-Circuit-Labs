`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/29 21:03:29
// Design Name: 
// Module Name: test_sender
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


module test_sender;


// Inputs
reg clk_div;
reg rst;
reg start;
reg [7:0] data_o;

// Outputs
wire status;
wire uart_out;

// Instantiate the Unit Under Test (UUT)
sender uut (
    .clk_div(clk_div), 
    .rst(rst), 
    .start(start), 
    .data_o(data_o), 


    .status(status), 
    .uart_out(uart_out)
);

// Clock generation
always #5 clk_div = ~clk_div; // 10ns period clock

initial begin
    // Initialize Inputs
    clk_div = 0;
    rst = 0;
    start = 0;
    data_o = 8'b0;

    // 发送数据
    #10;
    start = 1;
    #10;
    start = 0;
    data_o = 8'b10100001;
    #1600;

    #10;
    start = 1;
    #10;
    start = 0;
    data_o=8'b10101010;
    #1600;
    
    #10;
    start = 1;
    #10;
    start = 0;
    data_o=8'b11110000;

end

endmodule
