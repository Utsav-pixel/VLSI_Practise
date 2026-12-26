module top_module (
    input wire a,
    input wire b,
    input wire c,
    output wire y
);
    wire x;
    assign x = a & b;
    assign y = x | c;
// https://hdlbits.com/problems/verilog-language/basics/declaring-wires/
endmodule
