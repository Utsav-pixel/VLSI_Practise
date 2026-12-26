module top_module (
    input  logic a,
    input  logic b,
    output logic out
);

    assign out = a & b;
    // https://hdlbits.com/problems/getting-started/first-steps/and-gate/
endmodule
