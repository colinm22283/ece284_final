module mac #(parameter bw = 4,
             parameter psum_bw = 16)(
             input clk,
             input reset,
             input signed [bw-1:0] a, b,
             input signed [psum_bw-1:0] c,
             output signed [psum_bw-1:0] out,
             input x_unsigned
             );

  wire signed [7:0] sub_product;
  wire signed [2*bw:0] product;
  wire signed [psum_bw-1:0] psum;
  // wire signed [bw:0]   a_pad;

  bw_mult_m #(
      .WIDTH(4),
      .STAGES(4'b1111)
  ) multiplier(
      .clk_i(clk),
      .nrst_i(!reset),
      .flush_i(1'b0),
      .valid_i(1'b1),
      .ready_o(),
      .a_unsigned_i(x_unsigned),
      .b_unsigned_i(1'b0),
      .a_i(a),
      .b_i(b),
      .valid_o(),
      .ready_i(1'b1),
      .y_o(sub_product)
   );

   assign product = sub_product;

  // assign a_pad = x_unsigned ? {1'b0, a} : {a[bw-1], a};
  // assign product = a_pad * b;

  assign psum = product + c;
  assign out = psum;

endmodule
