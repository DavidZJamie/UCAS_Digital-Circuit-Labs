`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/09 15:39:29
// Design Name: 
// Module Name: test_latch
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


module test_latch;


// Inputs
reg [3:0] cnt0_in;
reg [3:0] cnt1_in;
reg [3:0] cnt2_in;
reg [3:0] cnt3_in;
reg latch;
//reg reset;

// Outputs
wire [3:0] cnt0;
wire [3:0] cnt1;
wire [3:0] cnt2;
wire [3:0] cnt3;

latch_16bit uut (
    .cnt0_in(cnt0_in), 
    .cnt1_in(cnt1_in), 
    .cnt2_in(cnt2_in), 
    .cnt3_in(cnt3_in), 
    .latch(latch), 
    //.reset(reset), 
    .cnt0(cnt0), 
    .cnt1(cnt1), 
    .cnt2(cnt2), 
    .cnt3(cnt3)
);

initial begin

    cnt0_in = 4'b0000;
    cnt1_in = 4'b0000;
    cnt2_in = 4'b0000;
    cnt3_in = 4'b0000;
    latch = 0;
    //reset = 0;

    #10;
    
    //reset = 1;
    #10;
    //reset = 0;
    #10;

    cnt0_in = 4'b1010;
    cnt1_in = 4'b1100;
    cnt2_in = 4'b1110;
    cnt3_in = 4'b1001;
    latch = 1;
    #10;
    latch = 0;
    #10;

    cnt0_in = 4'b0101;
    cnt1_in = 4'b0011;
    cnt2_in = 4'b0111;
    cnt3_in = 4'b0001;
    latch = 1;
    #10;
    latch = 0;
    #10;

    //reset = 1;
    #10;
    //reset = 0;
    #10;

    $finish;
end
      
endmodule


