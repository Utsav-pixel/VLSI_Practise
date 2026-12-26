module top_module (
    input logic [31:0] word,
    input logic [1:0] byte_sel,
    output logic [7:0] byte_out
);

    assign byte_out = (byte_sel == 2'd0) ? word[7:0]   :
                       (byte_sel == 2'd1) ? word[15:8]  :
                       (byte_sel == 2'd2) ? word[23:16] :
                                             word[31:24];
    // https://hdlbits.com/problems/verilog-language/vectors/byte-select/

endmodule
