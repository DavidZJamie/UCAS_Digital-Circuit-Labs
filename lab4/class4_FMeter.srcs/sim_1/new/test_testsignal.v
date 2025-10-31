`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/16 09:49:57
// Design Name: 
// Module Name: test_testsignal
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


module test_testsignal;

reg sys_clk;
//reg reset;
reg [1:0] testmode;

wire sigin;

test_signal uut (
    .sys_clk(sys_clk),
    //.reset(reset),
    .testmode(testmode),
    .sigin(sigin)
);

// 时钟生成
initial begin
    sys_clk = 0;
    forever #5 sys_clk = ~sys_clk; 
end

// 测试过程
initial begin

    //reset = 1;
    testmode = 2'b00;
    

    //#20 reset = 0;
    
    // 3125Hz
    testmode = 2'b00;
    #100000; 
    
    // 6250Hz
    testmode = 2'b01;
    #100000; 
    
    // 12500Hz
    testmode = 2'b10;
    #100000; 
    
    // 50Hz
    testmode = 2'b11;
    #100000; 
    

    $finish;
end

endmodule