module top_module (
    input wire [15:0] in_bus,
    output wire [7:0] byte0,
    output wire [7:0] byte1
);

    assign byte0 = in_bus[7:0];
    assign byte1 = in_bus[15:8];
    // https://hdlbits.com/problems/verilog-language/vectors/vector-part-select/
endmodule
