// Verilog starter generated from this problem's VHDL interface.
module top_module (
        input wire a,
    input wire b,
    input wire c,
    input wire d,
    input wire e,
    output wire [24:0] out_vec
);
    wire all_bit;
    assign all_bit= a & b & c & d & e;
    assign out_vec = {{20{1'b1}}, ~(a^all_bit),~(b^all_bit),~(c^all_bit),~(d^all_bit),~(e^all_bit)};
    https://hdlbits.com/problems/verilog-language/vectors/more-replication/

endmodule
