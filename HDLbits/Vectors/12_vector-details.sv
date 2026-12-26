module top_module (
    input logic [7:0] in_bus,
    output logic [7:0] out_bus
);

    assign out_bus = {in_bus [ 3 : 0 ], in_bus [ 7 : 4 ]};
        // https://hdlbits.com/problems/verilog-language/vectors/vector-details/
endmodule
