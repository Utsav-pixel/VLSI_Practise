module top_module (
    input logic [7:0] in,
    output logic [15:0] out
);

    assign out = {{8{in[7]}}, in};
    // https://hdlbits.com/problems/verilog-language/vectors/sign-extend/
endmodule
