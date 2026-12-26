// Given submodule -- do not modify.
module mod_a (
    input logic in1,
    input logic in2,
    output logic out
);
    assign out = in1 & in2;
endmodule

module top_module (
    input logic a,
    input logic b,
    output logic out
);

    mod_a inst1 (
        .in1(a),
        .in2(b),
        .out(out)
    );
    //https://hdlbits.com/problems/verilog-language/modules-hierarchy/instantiate-by-name/

endmodule
