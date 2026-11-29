module bw_mac #(parameter bw = 4,
             parameter psum_bw = 16)(
             
             input clk, reset,
             input signed [bw-1:0] a, b,
             input signed [psum_bw-1:0] c,
             output signed [psum_bw-1:0] out
             );
  
  wire n_reset;
  wire signed [2*bw+1:0] product;
  wire signed [psum_bw-1:0] psum;
  reg signed [psum_bw-1:0] c_pipe [0:bw-1];
  
  assign n_reset = ~reset;

  bw_mult_m #(.WIDTH(bw+1), .STAGES({bw{1'b1}})) BW_MULT (
    .clk_i(clk),      
    .nrst_i(n_reset),
    .flush_i(1'b0),  
    .valid_i(1'b1),        
    .a_unsigned_i(1'b0),
    .b_unsigned_i(1'b0),
    .a_i({1'b0, a}),          
    .b_i({b[bw-1], b}),
    .ready_i(1'b1),           
    .ready_o(),
    .valid_o(),
    .y_o(product)           
  );
  
  integer k;
  always @(posedge clk) begin
    c_pipe[0] <= c;
    for (k = 1; k < bw; k = k + 1)
      c_pipe[k] <= c_pipe[k-1];
  end
  
  assign psum = product + c;
  assign out = psum;

endmodule