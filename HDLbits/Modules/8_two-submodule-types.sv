// Given submodules -- do not modify.
module andgate (
    input logic in1,
    input logic in2,
    output logic out
);
    assign out = in1 & in2;
endmodule

module orgate (
    input logic in1,
    input logic in2,
    output logic out
);
    assign out = in1 | in2;
endmodule

module top_module (
    input logic a,
    input logic b,
    input logic c,
    input logic d,
    output logic out
);
    wire logic a1;
    wire logic a2;
    andgate and1(.in1(a),.in2(b),.out(a1));
    andgate and2(.in1(c),.in2(d),.out(a2));

    orgate or1(.in1(a1),.in2(a2),.out(out));
    // https://hdlbits.com/problems/verilog-language/modules-hierarchy/two-submodule-types/
    // Build out = (a AND b) OR (c AND d) using two andgate instances
    // and one orgate instance.

endmodule
