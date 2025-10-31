`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/01 17:16:17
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


module test1;

    // Input
    reg clk;
    reg rst;
    reg seq_in;

    // Output
    //wire judge;
    //wire [2:0] state;
    //wire [7:0] led_in;
    wire [7:0] sseg;
    wire [10:0] led;
    wire light;

    fsm uut (
        .clk(clk),
        .rst(rst),
        .seq_in(seq_in),
        // .state(state),
        // .judge(judge)
        // .led_in(led_in),
        .sseg(sseg),
        .led(led),
        .light(light)
    );

//creat a clk 
parameter PERIOD = 10;
initial begin
    clk = 0;
    # (PERIOD/2);
    forever #(PERIOD/2) clk = ~clk;
end

initial begin

    rst = 0;
    seq_in = 0;

    //reset
    rst = 1;
    #10;
    rst = 0;
    #10;

    //test wrong sequence
    seq_in = 1;
    #10;
    seq_in = 0;
    #10;
    seq_in = 1;
    #10;
    seq_in = 0;
    #10;
    seq_in = 1;
    #10;
    seq_in = 0;
    #10;
    //test right sequence
    seq_in = 1;
    #10;
    seq_in = 0;
    #10;
    seq_in = 0;
    #10;
    seq_in = 0;
    #10;
    seq_in = 1;
    #10;
    seq_in = 1;
    #10;
    seq_in = 1;
    #10;

    // Finish simulation
    $finish;
end

endmodule