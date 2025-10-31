`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/09 10:31:27
// Design Name: 
// Module Name: test_freq_range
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


module test_freq_range;

    // input
    //reg reset;
    reg SW7;
    reg signal_in;

    // output
    wire signal_out;

    frequency_range uut (
        //.reset(reset),
        .SW7(SW7),
        .signal_in(signal_in),
        .led(led),
        .signal_out(signal_out)
    );

    //  clock 10ns
    // parameter PERIOD = 10;
    // initial begin
    //     signal_in = 1'b0;
    //     #(PERIOD/2);
    //     forever #(PERIOD/2) signal_in = ~signal_in;
    // end

    integer i;
    // test
    initial begin
        // reset
        //reset = 1;
        SW7 = 0;
        signal_in = 0;

        // begin
        #20;
        //reset = 0;

        // low frequency
        #20;
        signal_in = 1;#40;
        signal_in = 0;#40;
        signal_in = 1;#40;
        signal_in = 0;#40;
        signal_in = 1;#40;
        signal_in = 0;#20;
        signal_in = 1;#40;
        signal_in = 0;#40;
        signal_in = 1;#40;
        signal_in = 0;#40;
        signal_in = 1;#40;
        signal_in = 0;#20;

        // high frequency
        #20;
        SW7 = 1;

        #10;
        for (i=0; i<50;i=i+1) begin
            signal_in = 1;#10;
            signal_in = 0;#10;
        end
        signal_in = 1;#10;
        signal_in = 0;#100;

        $finish;
    end



endmodule
