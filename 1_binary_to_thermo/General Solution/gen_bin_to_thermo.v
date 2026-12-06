module bin_to_thermo #(
    parameter DIN_WIDTH = 8
) (
    input  logic [DIN_WIDTH-1:0]    din,
    output logic [2**DIN_WIDTH-1:0] dout
);
    assign dout = ({{(2**DIN_WIDTH-1){1'b0}}, 1'b1} << din) - 1'b1;

endmodule