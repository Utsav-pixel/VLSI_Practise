module top_module(
    input in,clk,reset,
    input [2:0] state,
    output reg [2:0] next_state,
    output reg out); //

    parameter A=0, B=1, C=2, D=3,E=5;

     assign state = next_state;
  
    
    // State transition logic: next_state = f(state, in)
    always @(posedge clk) begin
    if (reset)
        next_state = A;
    else begin
        case(state)
			A: next_state =in?A:B;
			B: next_state =in?C:B;
			C: next_state =in?B:D;
			D: next_state =in?E:C;
			E: next_state =in?C:B;
        endcase
    end
    end
    
       always @(*) begin
        case(state)
			A: out =0;
			B: out =0;
			C: out =0;
			D: out =0;
			E: out =1;			
        endcase
    end 
    // Output logic:  out = f(state) for a Moore state machine

endmodule