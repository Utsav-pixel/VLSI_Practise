// Code your design here
module top_module(
    input in,clk,reset,A,  // if not A is B
    output reg out); //


    parameter S0=0, S1=1, S2=2, S3=3, S4=4,S5=5;
  reg [2:0] next_state,state;


    // State transition logic: next_state = f(state, in)
  always @(posedge clk) begin
    if (reset) 
            next_state <= S0;
	else
      
        state <= next_state;
      end
  always @(*) begin

        case(state)
			S0: next_state =A?S1:S2;
			S1: next_state =A?S0:S2;
			S2: next_state =A?S1:S3;
			S3: next_state =A?S1:S2;				
         // 	S4: next_state =in?S2:S5;	          	
         // 	S5: next_state =in?S3:S0;		
	
	
          
          default : next_state = S0;

        endcase
        end
    
    
      always @(*) begin
        case(state)

            S0: out = 0;
            S1: out = 1;
            S2: out = 0;
            S3: out = 1;
            default: out = 0;


        endcase
    end  
    // Output logic:  out = f(state) for a Moore state machine

endmodule
