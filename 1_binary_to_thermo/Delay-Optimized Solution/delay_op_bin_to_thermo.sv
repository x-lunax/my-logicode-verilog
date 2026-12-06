module bin_to_thermo #(
    parameter DIN_WIDTH = 8
) (
    input  logic [DIN_WIDTH-1:0] din,
    output logic [2**DIN_WIDTH-1:0] dout
);

  genvar i;
  generate
    for (i = 0; i < 2 ** DIN_WIDTH; i++) begin
      assign dout[i] = (DIN_WIDTH'(i) < din);
    end
  endgenerate

endmodule