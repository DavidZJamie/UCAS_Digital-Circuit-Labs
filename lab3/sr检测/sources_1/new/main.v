`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 10:05:04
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
    input sys_clk,
    input wire clk_i,
    input wire rst_n,
    input wire seq_in,

    output wire [7:0] sseg,// ctrl 7-seg display
    output wire light,//open or close the light
    output wire [7:0] led
    );

    wire clk_o;
    wire rst_db;
    wire rst = ~rst_db;


    //add a db_sr module
    db u_db(
        .clk(sys_clk),
        .button(clk_i),
        //.reset(rst),
        .db(clk_o)
    );

    db u_db_r(
        .clk(sys_clk),
        .button(rst_n),
        //.reset(rst),
        .db(rst_db)
    );

    //add a fsm module
    sr u_sr (
        .clk(clk_o),
        .rst(rst),
        .seq_in(seq_in),

        .sseg(sseg),
        .light(light),
        .led(led)
    );

endmodule
