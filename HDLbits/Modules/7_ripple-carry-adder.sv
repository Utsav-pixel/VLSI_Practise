// Given submodule -- do not modify.
module full_adder (
    input logic a,
    input logic b,
    input logic cin,
    output logic sum,
    output logic cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

module top_module (
    input logic [3:0] a,
    input logic [3:0] b,
    input logic cin,
    output logic [3:0] sum,
    output logic cout
);
    wire logic [2:0] cout_bus;
    full_adder inst1(.a(a[0]),.b(b[0]),.cin(cin),.sum(sum[0]),.cout(cout_bus[0]));
    full_adder inst2(.a(a[1]),.b(b[1]),.cin(cout_bus[0]),.sum(sum[1]),.cout(cout_bus[1]));
    full_adder inst3(.a(a[2]),.b(b[2]),.cin(cout_bus[1]),.sum(sum[2]),.cout(cout_bus[2]));
    full_adder inst4(.a(a[3]),.b(b[3]),.cin(cout_bus[2]),.sum(sum[3]),.cout(cout));
    // Instantiate four full_adder modules, connecting the carry-out of
    // each stage to the carry-in of the next (ripple-carry).

    // https://hdlbits.com/problems/verilog-language/modules-hierarchy/ripple-carry-adder/

endmodule
