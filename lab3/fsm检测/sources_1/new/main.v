`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/01 17:18:28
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
    output wire [10:0] led
    );

    wire clk_o;
    wire rst_db;
    wire rst = ~rst_db;

    //add a db_fsm module
    db u_db(
        .clk(sys_clk),
        .button(clk_i),
        //.reset(rst),
        .db(clk_o)
    );
    
    db u_db_r(
        .clk(sys_clk),
        .button(rst_n),
        //.reset(rst_n),
        .db(rst_db)
    );

    //add a fsm module
    fsm u_fsm (
        .clk(clk_o),
        .rst(rst),
        .seq_in(seq_in),

        .sseg(sseg),
        .light(light),
        .led(led)
    );

endmodule