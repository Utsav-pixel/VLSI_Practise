module top_module (
    input wire a,
    input wire b,
    output wire y
);

    assign y = ~ (a | b );
    // https://hdlbits.com/problems/verilog-language/basics/nor-gate/
endmodule
