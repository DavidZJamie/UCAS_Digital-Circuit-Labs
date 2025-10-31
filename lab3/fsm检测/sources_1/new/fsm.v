`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/01 15:36:41
// Design Name: 
// Module Name: fsm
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


module fsm(
    input wire clk,
    input wire rst,//reset
    input wire seq_in,//sequence input SW0

    output wire [7:0] sseg,
    output wire [10:0] led,
    output wire light
    //output wire judge
    );

    //reg  judge_out;

localparam[2:0]
    S0 = 3'b000,
    S1 = 3'b001,
    S2 = 3'b010,
    S3 = 3'b011,
    S4 = 3'b100,
    S5 = 3'b101,
    S6 = 3'b110;


reg [2:0] current_state; 
reg [7:0] led_in;

//100011
always @(posedge clk or posedge rst) begin
    if (rst) begin//rst=0 for reset
        current_state <= S0;
    end
    else begin
    case (current_state)
        S0: if (seq_in == 1) current_state <= S1;
        S1: if (seq_in == 0) current_state <= S2; else current_state <= S1;
        S2: if (seq_in == 0) current_state <= S3; else current_state <= S1;
        S3: if (seq_in == 0) current_state <= S4; else current_state <= S1;
        S4: if (seq_in == 1) current_state <= S5; else current_state <= S0;
        S5: if (seq_in == 1) current_state <= S6; else current_state <= S2;
        S6: if (seq_in == 1) current_state <= S1; else current_state <= S2;
        default: current_state = S0;
    endcase
    end
end

//output
always @(posedge clk or posedge rst) begin
    if (rst) begin
        led_in <= 8'b0;
    end else begin
        led_in <= {led_in[6:0], seq_in};
        // led_in[7]<=led_in[6];
        // led_in[6]<=led_in[5];
        // led_in[5]<=led_in[4];
        // led_in[4]<=led_in[3];
        // led_in[3]<=led_in[2];
        // led_in[2]<=led_in[1];
        // led_in[1]<=led_in[0];
        // led_in[0]<=seq_in;

    end
end

//test judge
// always @(posedge clk or posedge rst) begin
//     if (rst) begin
//         judge_out <= 0;
//     end else begin if (current_state == S6) begin
//             judge_out <= 1;
//         end else begin
//             judge_out <= 0;
//         end
//     end
// end
// assign state = current_state;
// assign judge = judge_out;

     led led_inst (
         //.clk(clk),
         //.rst(rst),
         .seq_in(led_in),
         .state(current_state),
         //.judge(judge),

         .led(led),
         .sseg(sseg),
         .light(light)
     );




endmodule