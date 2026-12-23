module top_module (
    input logic [7:0] in,
    output logic [7:0] out
);

    assign out = {in[0], in[1], in[2], in[3], in[4], in[5], in[6], in[7]};
    // https://hdlbits.com/problems/verilog-language/vectors/bit-reversal/
endmodule
