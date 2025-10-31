`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/29 20:24:20
// Design Name: 
// Module Name: test_receiver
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


module test_receiver;

// Inputs
reg clk_div;
reg rst;
reg uart_in;

// Outputs
wire [7:0] data_i;
wire  valid;

// Instantiate the Unit Under Test (UUT)
receiver uut (
    .clk_div(clk_div), 
    .rst(rst), 
    .uart_in(uart_in), 

    .data_i(data_i), 
    .valid(valid)
);

// Clock generation
always #5 clk_div = ~clk_div; // 100MHz clock

initial begin
    // Initialize Inputs
    clk_div = 0;
    rst = 0;
    uart_in = 1;

    // Reset the receiver
    rst = 1;
    #10;
    rst = 0;

    // Send a start bit (0)
    uart_in = 0;
    #160; // Wait for 16 clock cycles

    // Send 8 data bits 10000101
    uart_in = 1; #160; // Bit 0
    uart_in = 0; #160; // Bit 1
    uart_in = 0; #160; // Bit 2
    uart_in = 0; #160; // Bit 3
    uart_in = 0; #160; // Bit 4
    uart_in = 1; #160; // Bit 5
    uart_in = 0; #160; // Bit 6
    uart_in = 1; #160; // Bit 7

    // Send a stop bit (1)
    uart_in = 1;
    #160;

     // Send a start bit (0)
    uart_in = 0;
    #160; // Wait for 16 clock cycles

    // Send 8 data bits 11110000
    uart_in = 1; #160; // Bit 0
    uart_in = 1; #160; // Bit 1
    uart_in = 1; #160; // Bit 2
    uart_in = 1; #160; // Bit 3
    uart_in = 0; #160; // Bit 4
    uart_in = 0; #160; // Bit 5
    uart_in = 0; #160; // Bit 6
    uart_in = 0; #160; // Bit 7

    // Send a stop bit (1)
    uart_in = 1;
    #160;
    
    // Send a start bit (0)
    uart_in = 0;
    #160; // Wait for 16 clock cycles

    // Send 8 data bits 00001111
    uart_in = 0; #160; // Bit 0
    uart_in = 0; #160; // Bit 1
    uart_in = 0; #160; // Bit 2
    uart_in = 0; #160; // Bit 3
    uart_in = 1; #160; // Bit 4
    uart_in = 1; #160; // Bit 5
    uart_in = 1; #160; // Bit 6
    uart_in = 1; #160; // Bit 7

    // Send a stop bit (1)
    uart_in = 1;
    #160;



end

endmodule
