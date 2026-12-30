// Code your design here
module top_module(
    input in,clk,reset,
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
			S0: next_state =in?S1:S0;
			S1: next_state =in?S2:S3;
			S2: next_state =in?S2:S3;
			S3: next_state =in?S1:S0;				
          //	S4: next_state =S0;	          	
          //	S5: next_state =in?S3:S0;		
	
	
          
          default : next_state = S0;

        endcase
        end
    
    
      always @(*) begin
        case(state)

            S0: out = 0;
            S1: out = in;
            S2: out = 1;
            S3: out = in;            
          	//S4: out = ~in;

            default: out = 0;


        endcase
    end  
    // Output logic:  out = f(state) for a Moore state machine

endmodule
