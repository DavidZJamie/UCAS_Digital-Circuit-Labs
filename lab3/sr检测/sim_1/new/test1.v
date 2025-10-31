`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 15:29:44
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

    reg clk;
    reg rst;
    reg seq_in;

    wire [7:0] led;
    wire [7:0] sseg;
    wire light;

    sr uut (
        .clk(clk), 
        .rst(rst), 
        .seq_in(seq_in), 
        .led(led), 
        .sseg(sseg), 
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
        clk = 0;
        rst = 0;
        seq_in = 0;

        rst = 1;
        #10;
        rst = 0;

        //test wrong sequence
        #10 seq_in = 1;
        #10 seq_in = 0;
        #10 seq_in = 1;
        #10 seq_in = 0;
        #10 seq_in = 1;
        #10 seq_in = 0;
        #10 seq_in = 1;

        #10 seq_in = 1;
        #10 seq_in = 0;
        #10 seq_in = 0;
        #10 seq_in = 0;
        #10 seq_in = 1;
        #10 seq_in = 1;

        #100;
        $finish;
    end


endmodule
