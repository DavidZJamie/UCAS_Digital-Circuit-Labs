`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/26 15:41:15
// Design Name: 
// Module Name: main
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



module main(
    input system_clk,
    input clk_i,
    input rst_n,
    input [3:0] ctrl,
    input [3:0] din,
    output [3:0] an,
    output [7:0] sseg
);

    wire clk_o;
    //wire [3:0] din;
    wire [3:0] cnt;//count

//add a db_fsm module
    db_fsm u_db_fsm(
        .clk(system_clk),
        .sw(clk_i),
        .db(clk_o)
    );

    //add a tongbu_add module
   tongbu_sub u_tongbu_sub(
        .clk(clk_o),
        .rst(rst_n),
        .enable(ctrl),
        .cnt(cnt)
    );

    //assign din=cnt;
    //add a scan_led_hex_disp_top module
    scan_led_hex_disp_top u_scan_led_hex_disp_top(
        .clk(clk_o),
        .rst_n(rst_n),
        .din(cnt),
        .ctrl(ctrl),
        .an(an),
        .sseg(sseg)
    );
    
endmodule
