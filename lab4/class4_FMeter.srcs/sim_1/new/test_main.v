`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/16 10:21:43
// Design Name: 
// Module Name: test_main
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


module test_main;

reg sys_clk;
//reg rst_n;
reg [1:0] testmode;


wire led;
wire led_o;
wire [3:0] anode;
wire [6:0] seg;
reg out_sign;

main uut (
    .sys_clk(sys_clk),
    //.rst_n(rst_n),
    .testmode(testmode),
    .SW7(0),
    .SW6(1),
    .out_signal(out_sign),

    .led(led),
    .led_o(led_o),
    .anode(anode),
    .seg(seg)
);

initial begin
    sys_clk = 0;
    forever #5 sys_clk = ~sys_clk; 
end
initial begin
    out_sign = 0;
    forever #250000 out_sign = ~out_sign; 
end


initial begin


end
endmodule
