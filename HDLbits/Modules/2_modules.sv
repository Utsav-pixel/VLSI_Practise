// SystemVerilog starter generated from this problem's VHDL interface.
module top_module (
        input logic a,
    input logic b,
    output logic y
);
    child_func inst1(
        .a(a),
        .b(b),
        .y(y)
    );

endmodule

module child_func (
        input logic a,
    input logic b,
    output logic y
);

    assign y = a^b;
    // https://hdlbits.com/problems/verilog-language/modules-hierarchy/modules/
endmodule