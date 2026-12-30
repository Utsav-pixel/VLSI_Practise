// Given submodule -- do not modify.
module mod_a (
    input logic in,
    output logic out
);
    assign out = ~in;
endmodule

module top_module (
    input logic in,
    output logic out
);
    wire i;
    mod_a inst1(.in(in),.out(i));
    mod_a inst2(.in(i),.out(out));
    // https://hdlbits.com/problems/verilog-language/modules-hierarchy/intermediate-wire/
    // Instantiate two copies of mod_a and chain them together using an
    // intermediate wire, so that the second inverter undoes the first.

endmodule
