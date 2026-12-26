`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 02:33:01 AM
// Design Name: 
// Module Name: Q12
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


module Q12(
    input [1:0] sel,  // A ,B
    input  C,D,E,
    output reg Y
    );

    always @(*) begin
    case(sel)
    2'd0 : Y = (!C&!D&E) | (!C&D&!E) | (C&D&E);
    2'd1 : Y = (!C&!D&!E) | (!C&D&!E) | (C&!D&!E) | (C&D&E);
    2'd2 : Y = (!C&!D&!E) | (!C&!D&E) | (!C&D&E) | (C&!D&E);
    2'd3 : Y = (!C&!D&!E) | (!C&D&E) | (C&!D&E) | (C&D&!E);
    endcase 
    end
endmodule
