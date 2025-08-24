`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.08.2025 19:17:49
// Design Name: 
// Module Name: Divide_3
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


module Divide_3(
    input clk,rst,
    output clk_out
    );
    reg [1:0] pos_cnt;
    reg [1:0] neg_cnt;
    always @(posedge clk)
        if(rst)
            pos_cnt<= 0;
        else if(pos_cnt==2)
            pos_cnt<=0;
        else 
            pos_cnt=pos_cnt+1;
     
    always@(negedge clk)
        if(rst)
            neg_cnt<= 0;
        else if(pos_cnt==2)
            neg_cnt<=0;
        else 
            neg_cnt=neg_cnt+1;
     assign clk_out= ((pos_cnt==2) | (neg_cnt==2));     
endmodule
