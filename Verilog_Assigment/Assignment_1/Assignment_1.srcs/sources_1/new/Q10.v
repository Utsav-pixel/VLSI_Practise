`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 02:27:58 AM
// Design Name: 
// Module Name: Q10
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


module Q10(
    input A,B,C,
    output F
    );
  assign  F = (A&!B)|(B&C)|(!A&B&!C)|(A&B&C);
endmodule


module Q11(
    input X,Y,Z,
    output F
    );
  assign  F = (!X&!Y&Z)| (X&!Y&Z)|(X&Z);
endmodule
