module top_module (
    input logic [7:0] byte3,
    input logic [7:0] byte2,
    input logic [7:0] byte1,
    input logic [7:0] byte0,
    input logic [1:0] pattern,
    output logic [31:0] word,
    output logic [7:0] repeated
);

    assign word = {byte3, byte2, byte1, byte0};
    assign repeated = {4{pattern}};
    https://hdlbits.com/problems/verilog-language/vectors/concat-replicate/

endmodule
