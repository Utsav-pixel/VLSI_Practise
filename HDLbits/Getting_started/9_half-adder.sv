module top_module (
    input logic a,
    input logic b,
    output logic sum,
    output logic cout
);

    assign sum = a ^ b;
    assign cout = a & b;
// https://hdlbits.com/problems/verilog-language/basics/half-adder/
endmodule
