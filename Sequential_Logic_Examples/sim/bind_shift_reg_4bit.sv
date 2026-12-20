`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 17:14:06
// Design Name: 
// Module Name: bind_shift_reg_4bit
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
bind shift_reg_4bit shift_reg_4bit_sva u_shift_reg_4bit_sva (
    .clk      (clk),
    .rst_n    (rst_n),
    .enable   (enable),
    .serial_i (serial_i),
    .q_out    (q_out)
);