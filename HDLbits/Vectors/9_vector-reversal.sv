module top_module (
    input wire [7:0] in_bus,
    output wire [7:0] out_bus
);

    assign out_bus = {in_bus [ 0 ], in_bus [ 1 ], in_bus [ 2 ], in_bus [ 3 ], in_bus [ 4 ], in_bus [ 5 ], in_bus [ 6 ], in_bus [ 7 ]};
    // https://hdlbits.com/problems/verilog-language/vectors/vector-reversal/
endmodule
