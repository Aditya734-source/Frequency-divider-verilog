`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.08.2025 16:13:25
// Design Name: 
// Module Name: Divide_by_2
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


module Divide_by_2(
    input clk,rst,
    output reg clk_out
    );
    always@(posedge clk)
        if(rst)
            clk_out<=0;
        else
            clk_out=~clk_out;
endmodule
