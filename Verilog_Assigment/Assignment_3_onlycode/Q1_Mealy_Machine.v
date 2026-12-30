module top_module(
    input in,clk,reset,
    output reg out); //


    parameter A=0, B=1, C=2, D=3, E=4;
  reg [2:0] next_state,state;


    // State transition logic: next_state = f(state, in)
  always @(posedge clk) begin
    if (reset) 
            next_state <= A;
	else
      
        state <= next_state;
      end
  always @(*) begin

        case(state)
			A: next_state =in?A:B;
			B: next_state =in?C:B;
			C: next_state =in?A:D;
			D: next_state =in?C:A;			
          default : next_state = A;

        endcase
        end
    
    
      always @(*) begin
        case(state)
			A: out =0;
			B: out =0;
			C: out =0;
			D: out =in;	
          default: out = 0;

        endcase
    end  
    // Output logic:  out = f(state) for a Moore state machine

endmodule
