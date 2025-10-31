`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/01 00:53:47
// Design Name: 
// Module Name: debounce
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

module db (
    input  wire clk,      // 系统时钟
    input  wire button,   // 按键输入
    output wire db        // 消抖后的输出
);

    // 状态编码
    localparam [2:0]
        IDLE      = 3'b000,  // 空闲状态
        PRESS_S1  = 3'b001,  // 按下确认状态1
        PRESS_S2  = 3'b010,  // 按下确认状态2
        PRESS_S3  = 3'b011,  // 按下确认状态3
        PRESSED   = 3'b100,  // 按下稳定状态
        RELEASE_S1= 3'b101,  // 释放确认状态1
        RELEASE_S2= 3'b110,  // 释放确认状态2
        RELEASE_S3= 3'b111;  // 释放确认状态3

    // 计数器位宽（20位@100MHz时钟 ≈ 10ms）
    localparam CNT_WIDTH = 20;
    
    // 内部信号定义
    reg [2:0]            state_r = IDLE;  // 当前状态，上电初始化为IDLE
    reg [2:0]            next_state;      // 下一状态
    reg [CNT_WIDTH-1:0]  count_r = 0;     // 计数器，上电初始化为0
    wire                 time_up;          // 计时完成标志
    reg                  db_r;         // 输出寄存器

    // 计数器逻辑
    localparam MAX_COUNT = 20'hFFFFF;  // 20位全1
    assign time_up = (count_r == MAX_COUNT);
    
    always @(posedge clk) begin
        if (state_r != next_state)
            count_r <= 0;
        else if (count_r != MAX_COUNT)  // 防止溢出
            count_r <= count_r + 1;
    end

    // 状态寄存器
    always @(posedge clk) begin
        state_r <= next_state;
    end

    // 状态转换和输出逻辑
    always @(*) begin
        // 默认保持当前状态
        next_state = state_r;
        db_r = 1'b0;

        case (state_r)
            IDLE: begin
                if (button)
                    next_state = PRESS_S1;
            end

            PRESS_S1: begin
                if (!button)
                    next_state = IDLE;
                else if (time_up)
                    next_state = PRESS_S2;
            end

            PRESS_S2: begin
                if (!button)
                    next_state = IDLE;
                else if (time_up)
                    next_state = PRESS_S3;
            end

            PRESS_S3: begin
                if (!button)
                    next_state = IDLE;
                else if (time_up)
                    next_state = PRESSED;
            end

            PRESSED: begin
                db_r = 1'b1;
                if (!button)
                    next_state = RELEASE_S1;
            end

            RELEASE_S1: begin
                db_r = 1'b1;
                if (button)
                    next_state = PRESSED;
                else if (time_up)
                    next_state = RELEASE_S2;
            end

            RELEASE_S2: begin
                db_r = 1'b1;
                if (button)
                    next_state = PRESSED;
                else if (time_up)
                    next_state = RELEASE_S3;
            end

            RELEASE_S3: begin
                db_r = 1'b1;
                if (button)
                    next_state = PRESSED;
                else if (time_up)
                    next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end

    // 输出赋值
    assign db = db_r;

endmodule

/*
module  db(
    input   reset,
    input   clk,
    input   sw,
    
    output reg db
) ;
//  状态声明
localparam[ 2:0 ]
    zero   = 3'b000 ,
    wait1_1 = 3'b001 ,
    wait1_2 = 3'b010 ,
    wait1_3 = 3'b011 ,
    one    = 3'b100 ,
    wait0_1 = 3'b101 ,
    wait0_2 = 3'b110 ,
    wait0_3 = 3'b111 ;
////  定时器的位数 ( 2^N * 20 ns = 10 ms tick )
//localparam N = 19 ;
//  定时器的位数 ( 2^N * 10 ns = 10 ms tick )
localparam N = 20 ;
// 信号声明
reg[ N-1:0]  q_reg ;
wire[ N-1:0 ]  q_next ;
wire m_tick ;
reg[ 2:0 ] state_reg = 3'b000 ;
reg[ 2:0 ] state_next ;

// 10 ms tick 计数发生器
always  @ ( posedge clk )
    q_reg<= q_next ;
    
assign  q_next = q_reg + 1 ; // 下一状态逻辑
assign  m_tick = ( q_reg == 0 ) ? 1'b1 : 1'b0 ; // tick输出

always@ (posedge clk or posedge reset )
    if  ( reset )
        state_reg<= zero ;
    else
        state_reg<= state_next ;

// always@ (posedge clk)
//     state_reg <= state_next ;
        
always  @*
begin
    state_next = state_reg ; 
    db = 1'b0 ;           
    case  (state_reg )
        zero :
            if  (sw )
                state_next = wait1_1 ;
        wait1_1 :
            if  ( ~sw )
                state_next = zero ;
            else if  (m_tick )
                state_next = wait1_2;
        wait1_2 :
            if  ( ~sw )
                state_next = zero ;
            else if  (m_tick )
                state_next = wait1_3 ;
        wait1_3 :
            if  ( ~sw )
                state_next = zero ;
            else if  (m_tick )
                state_next = one ;
        one :
        begin
            db = 1'b1 ;
            if  ( ~sw )
                state_next = wait0_1 ;
        end
        wait0_1 :
        begin
            db = 1'b1 ;
            if(sw)
                state_next =one ;
            else if(m_tick )
                state_next = wait0_2;
        end
        wait0_2 :
        begin
            db = 1'b1 ;
            if(sw)
                state_next =one ;
            else if(m_tick )
                state_next = wait0_3 ;
        end
        wait0_3 :
        begin
            db = 1'b1 ;
            if(sw)
                state_next =one ;
            else if(m_tick )
                state_next = zero ;
        end
        default :state_next = zero ;
    endcase
end
endmodule
*/
