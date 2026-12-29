// Verilog starter generated from this problem's VHDL interface.
module xor_func (
        input logic in1,
    input logic in2,
    output logic out
);
    assign out= in1 ^ in2 ;

endmodule

module top_module (
        input logic a,
    input logic b,
    input logic c,
    output logic y
);
    logic t;
    xor_func inst1(
        .in1(a),
        .in2(b),
        .out(t)
    );
    assign y = t & c;
    // https://hdlbits.com/problems/verilog-language/modules-hierarchy/connect-ports-position/

endmodule


