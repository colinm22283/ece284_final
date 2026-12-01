module sfu #(parameter col     = 8,
             parameter psum_bw = 16)(
             
             input clk, reset, acc, acc_shift,
             input  [psum_bw*col-1:0] in,
             output [psum_bw*col-1:0] out,
             input relu_disable
             );

  reg signed [psum_bw-1:0] acc_q [0:col-1];
  genvar i;
  
  generate
      for (i=0; i<col; i=i+1) begin : acc_gen
        always @(posedge clk) begin
            if (reset) begin
                acc_q[i] <= 0;
            end
            else if (acc) begin
                if (acc_shift) begin
                    acc_q[i] <= acc_q[i] + (16 * $signed(in[psum_bw*(i+1)-1:psum_bw*i]));
                end
                else begin
                    acc_q[i] <= acc_q[i] + $signed(in[psum_bw*(i+1)-1:psum_bw*i]);
                end
            end
        end
        
        assign out[psum_bw*(i+1)-1:psum_bw*i] = relu_disable ?
            (acc_q[i]) :
            (acc_q[i][psum_bw-1] ? 0 : acc_q[i]);
      end
  endgenerate
endmodule
