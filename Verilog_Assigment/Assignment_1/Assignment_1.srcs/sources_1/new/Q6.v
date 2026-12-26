`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 01:56:36 AM
// Design Name: 
// Module Name: Q5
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



module Q6(
    input A,B,C,D,
    output Y1,Y2,Y3
    );
    assign Y1 = (!A&!C)|(A&!B)| (B&C);
    assign Y2 = (!A&C)|(!A&!B)| (!B&C)|(A&B&!C);
    assign Y3 = (A&B&!D) | (!A&!C&!D)| (!A&B&C&D);
endmodule
