module top_module (
    input wire [3:0] a,
    input wire [3:0] b,
    input wire [3:0] c,
    input wire [3:0] d,
    output wire [3:0] y_and,
    output wire [3:0] y_or,
    output wire [3:0] y_xor
);

    assign y_and = a & b & c & d;
    assign y_or = a | b | c | d;
    assign y_xor = a ^ b ^ c ^ d;
    // https://hdlbits.com/problems/verilog-language/vectors/four-input-gates/
endmodule
