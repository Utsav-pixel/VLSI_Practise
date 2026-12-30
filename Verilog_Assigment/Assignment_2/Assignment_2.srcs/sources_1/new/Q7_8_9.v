`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 02:25:43 PM
// Design Name: 
// Module Name: Q7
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

//1,2,3,5,6,7,0
module Q7(
    input clk,
    output reg [2:0] Y1
    );
    initial  Y1 = 3'h0;
    always @(posedge clk)begin
        if  (Y1>=7)
            Y1 <= 1'd0;
        else if (Y1==3'h3)
            Y1<=3'h5;  
        else 
             Y1 <= Y1 + 1'd1;       
    end  
endmodule

// 0,1,4,5,6,7,0 and repeat
module Q8(  
    input clk,
    output reg [2:0] Y2
    );
    
     initial  Y2 = 3'h0;
    always @(posedge clk)begin
        if  (Y2>=7)
            Y2 <= 1'd0;
        else if (Y2==3'h1)
            Y2 <= 3'h4;  
        else 
             Y2<= Y2 + 1'd1;       
    end  
endmodule


module T_FF(
    input clk,
    input reset,
    input T,
    output reg Q
);

    always @(posedge clk) begin
        if (reset)
            Q <= 1'b0;
        else if (T)
            Q <= ~Q;
    end

endmodule


module Q9(
    input clk,
    input reset,
    output [3:0] Q
);

    wire [3:0] T;

    assign T[0] = 1'b1;
    assign T[1] = Q[0];
    assign T[2] = Q[1] & Q[0];
    assign T[3] = Q[2] & Q[1] & Q[0];

    wire reset_count = Q[3] & Q[0];

    T_FF ff0(clk, reset | reset_count, T[0], Q[0]);
    T_FF ff1(clk, reset | reset_count, T[1], Q[1]);
    T_FF ff2(clk, reset | reset_count, T[2], Q[2]);
    T_FF ff3(clk, reset | reset_count, T[3], Q[3]);

endmodule

