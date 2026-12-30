// Given submodule -- do not modify.
module mod_a (
    input logic in1,
    input logic in2,
    output logic out
);
    assign out = in1 & in2;
endmodule

module top_module (
    input logic [3:0] a,
    input logic [3:0] b,
    output logic [3:0] out
);
    mod_a inst1(.in1(a[0]),.in2(b[0]),.out(out[0]));
    mod_a inst2(.in1(a[1]),.in2(b[1]),.out(out[1]));
    mod_a inst3(.in1(a[2]),.in2(b[2]),.out(out[2]));
    mod_a inst4(.in1(a[3]),.in2(b[3]),.out(out[3]));
    // https://hdlbits.com/problems/verilog-language/modules-hierarchy/instantiate-multiple/

endmodule
