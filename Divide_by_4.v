`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.08.2025 16:25:39
// Design Name: 
// Module Name: Divide_by_4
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


module Divide_by_4(
    input clk,rst,
    output reg clk_out,clk_div_2
    );
    always@(posedge clk)
        if(rst)
            clk_div_2<=0;
        else
            clk_div_2=~clk_div_2;

     always@(posedge clk_div_2)
        if(rst)
            clk_out<=0;
        else
            clk_out=~clk_out;
endmodule
