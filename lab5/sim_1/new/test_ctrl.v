`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/30 11:20:41
// Design Name: 
// Module Name: test_ctrl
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


module test_ctrl;
// Inputs
reg clk_div;
reg rst;
reg valid;
reg [7:0] data_i;
reg status;

// Outputs
wire [7:0] data_o;
wire start;

ctrl uut (
    .clk_div(clk_div), 
    .rst(rst), 
    .valid(valid), 
    .data_i(data_i), 
    .status(status), 
    .data_o(data_o), 
    .start(start)
);

always #5 clk_div = ~clk_div;

initial begin
    // Initialize
    clk_div = 0;
    rst = 1;
    valid = 0;
    data_i = 0;
    status = 0;

    #20;
    rst = 0;

    // Test sequence
    #1000;
    valid = 1;
    data_i = 8'b10000101;
    status = 1;

    #1000;
    valid = 1;
    data_i = 8'b00001111;
    status = 1;

    #1000;
    valid = 0;
    data_i = 8'b00000000;
    status = 0;

    #1000;
    valid = 1;
    data_i = 8'b11110000;
    status = 1;


    #100;
end


endmodule
