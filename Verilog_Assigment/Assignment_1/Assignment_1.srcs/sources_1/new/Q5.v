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
module Q5(
    input A,B,C,D,
    output Y
    );
    
    assign Y = (A&B)^(A&C)^(A&D)^(B&C)^(B&D)^(C&D);
endmodule


