`timescale 1ns / 1ps


module freq_division(
    input clk_sys,//system_clk
    input rst,

    output reg clk_1kHz = 0,
    output reg clk_div = 0
    );

reg [9:0] counter = 10'd0;
reg [15:0] count_1kHz = 16'd0;
reg mode=0;

//create 9600Hz*16 clk_div
always @ (posedge clk_sys)begin
    case (mode)
        0:begin
            if(counter==324)begin
                counter <= 0;
                clk_div <= ~clk_div;
                mode <= 1;
            end else begin
                counter <= counter + 1;
                clk_div <= clk_div;
            end
        end
        1:begin
            if(counter==325)begin
                counter <= 0;
                clk_div <= ~clk_div;
                mode <= 0;
            end else begin
                counter <= counter + 1;
                clk_div <= clk_div;
            end
        end
        default:
            if(counter==325)begin
            counter <= 0;
            clk_div <= ~clk_div;
            mode <= 0;
        end else begin
            counter <= counter + 1;
            clk_div <= clk_div;
        end
    endcase
end

//create 1kHz clk_1kHz to scan the 7-segment display
always @ (posedge clk_sys)begin
    if(count_1kHz == 49999)begin
        count_1kHz <= 0;
        clk_1kHz <= ~clk_1kHz;
    end else begin
        count_1kHz <= count_1kHz + 1;
        clk_1kHz <= clk_1kHz;
    end
end
endmodule
