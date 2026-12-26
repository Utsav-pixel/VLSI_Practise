module top_module (
    input logic a,
    input logic b,
    input logic sel,
    output logic out
);

    assign out = sel ? b : a;
    // https://hdlbits.com/problems/verilog-language/basics/mux2to1/
endmodule
