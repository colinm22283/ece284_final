module full_adder_m (
	a_i,
	b_i,
	c_i,
	y_o,
	c_o
);
	input wire a_i;
	input wire b_i;
	input wire c_i;
	output wire y_o;
	output wire c_o;
	assign {c_o, y_o} = (a_i + b_i) + c_i;
endmodule
module bw_mult_m (
	clk_i,
	nrst_i,
	flush_i,
	valid_i,
	ready_o,
	a_unsigned_i,
	b_unsigned_i,
	a_i,
	b_i,
	valid_o,
	ready_i,
	y_o
);
	reg _sv2v_0;
	parameter integer WIDTH = 32;
	parameter [WIDTH - 1:0] STAGES = 1'sb0;
	input wire clk_i;
	input wire nrst_i;
	input wire flush_i;
	input wire valid_i;
	output wire ready_o;
	input wire a_unsigned_i;
	input wire b_unsigned_i;
	input wire [WIDTH - 1:0] a_i;
	input wire [WIDTH - 1:0] b_i;
	output wire valid_o;
	input wire ready_i;
	output wire [(2 * WIDTH) - 1:0] y_o;
	reg [WIDTH - 1:0] ands_q [WIDTH - 1:0];
	reg [WIDTH - 1:0] ands_d [WIDTH - 1:0];
	reg [WIDTH - 1:0] sums_q [WIDTH - 1:0];
	wire [WIDTH - 1:0] sums_d [WIDTH - 1:0];
	reg [WIDTH - 2:0] carries_q [WIDTH - 1:0];
	wire [WIDTH - 2:0] carries_d [WIDTH - 1:0];
	reg [1:0] unsigned_q [WIDTH - 1:0];
	wire [1:0] unsigned_d [WIDTH - 1:0];
	wire valid [WIDTH:0];
	wire ready [WIDTH:0];
	wire [WIDTH - 1:0] final_carries;
	assign ready_o = ready[0];
	assign ready[WIDTH] = ready_i;
	assign valid_o = valid[WIDTH];
	assign valid[0] = valid_i;
	assign unsigned_d[0] = {b_unsigned_i, a_unsigned_i};
	genvar _gv_i_1;
	genvar _gv_j_1;
	generate
		for (_gv_i_1 = 0; _gv_i_1 < (WIDTH - 1); _gv_i_1 = _gv_i_1 + 1) begin : I_HATE_QUARTUS_1
			localparam i = _gv_i_1;
			assign unsigned_d[i + 1] = unsigned_q[i];
		end
	endgenerate
	assign y_o[WIDTH - 1:0] = OUTPUT_GEN[WIDTH - 1].y_q;
	generate
		for (_gv_i_1 = 0; _gv_i_1 < WIDTH; _gv_i_1 = _gv_i_1 + 1) begin : I_HATE_QUARTUS_2
			localparam i = _gv_i_1;
			reg valid_q;
			reg valid_d;
			if (STAGES[i]) begin : I_HATE_QUARTUS_3
				assign ready[i] = ready[i + 1] || !valid_q;
				assign valid[i + 1] = valid_q;
				always @(*) begin
					if (_sv2v_0)
						;
					valid_d = valid_q;
					if (ready[i + 1])
						valid_d = 1'b0;
					if ((!valid_d && valid[i]) && ready[i])
						valid_d = 1'b1;
				end
				always @(posedge clk_i)
					if (!nrst_i || flush_i)
						valid_q <= 1'sb0;
					else
						valid_q <= valid_d;
			end
			else begin : I_HATE_QUARTUS_4
				assign ready[i] = ready[i + 1];
				assign valid[i + 1] = valid[i];
			end
		end
		for (_gv_i_1 = 0; _gv_i_1 < WIDTH; _gv_i_1 = _gv_i_1 + 1) begin : INPUT_GEN
			localparam i = _gv_i_1;
			reg [WIDTH - 1:0] a_q;
			wire [WIDTH - 1:0] a_d;
			reg [(WIDTH - i) - 1:0] b_q;
			wire [(WIDTH - i) - 1:0] b_d;
			if (i == 0) begin : I_HATE_QUARTUS_5
				assign a_d = a_i;
				assign b_d = b_i;
			end
			else begin : I_HATE_QUARTUS_6
				assign a_d = INPUT_GEN[i - 1].a_q;
				assign b_d = INPUT_GEN[i - 1].b_q[WIDTH - i:1];
			end
			if (STAGES[i]) begin : I_HATE_QUARTUS_7
				always @(posedge clk_i)
					if (ready[i] && valid[i]) begin
						a_q <= a_d;
						b_q <= b_d;
					end
			end
			else begin : I_HATE_QUARTUS_8
				wire [WIDTH:1] sv2v_tmp_61209;
				assign sv2v_tmp_61209 = a_d;
				always @(*) a_q = sv2v_tmp_61209;
				wire [WIDTH - _gv_i_1:1] sv2v_tmp_7685A;
				assign sv2v_tmp_7685A = b_d;
				always @(*) b_q = sv2v_tmp_7685A;
			end
		end
		for (_gv_i_1 = 0; _gv_i_1 < WIDTH; _gv_i_1 = _gv_i_1 + 1) begin : OUTPUT_GEN
			localparam i = _gv_i_1;
			reg [i:0] y_q;
			wire [i:0] y_d;
			if (i != 0) begin : I_HATE_QUARTUS_9
				assign y_d[i - 1:0] = OUTPUT_GEN[i - 1].y_q;
			end
			if (STAGES[i]) begin : I_HATE_QUARTUS_10
				always @(posedge clk_i)
					if (ready[i] && valid[i])
						y_q <= y_d;
			end
			else begin : I_HATE_QUARTUS_11
				wire [(_gv_i_1 >= 0 ? _gv_i_1 + 1 : 1 - _gv_i_1):1] sv2v_tmp_E3941;
				assign sv2v_tmp_E3941 = y_d;
				always @(*) y_q = sv2v_tmp_E3941;
			end
		end
		for (_gv_i_1 = 0; _gv_i_1 < WIDTH; _gv_i_1 = _gv_i_1 + 1) begin : I_HATE_QUARTUS_12
			localparam i = _gv_i_1;
			if (STAGES[i]) begin : I_HATE_QUARTUS_13
				always @(posedge clk_i)
					if (ready[i] && valid[i]) begin
						ands_q[i] <= ands_d[i];
						sums_q[i] <= sums_d[i];
						carries_q[i] <= carries_d[i];
						unsigned_q[i] <= unsigned_d[i];
					end
			end
			else begin : I_HATE_QUARTUS_14
				wire [WIDTH:1] sv2v_tmp_0D881;
				assign sv2v_tmp_0D881 = ands_d[i];
				always @(*) ands_q[i] = sv2v_tmp_0D881;
				wire [WIDTH:1] sv2v_tmp_708B0;
				assign sv2v_tmp_708B0 = sums_d[i];
				always @(*) sums_q[i] = sv2v_tmp_708B0;
				wire [((WIDTH - 2) >= 0 ? WIDTH - 1 : 3 - WIDTH):1] sv2v_tmp_48F18;
				assign sv2v_tmp_48F18 = carries_d[i];
				always @(*) carries_q[i] = sv2v_tmp_48F18;
				wire [2:1] sv2v_tmp_FCE42;
				assign sv2v_tmp_FCE42 = unsigned_d[i];
				always @(*) unsigned_q[i] = sv2v_tmp_FCE42;
			end
		end
		for (_gv_i_1 = 0; _gv_i_1 < WIDTH; _gv_i_1 = _gv_i_1 + 1) begin : I_HATE_QUARTUS_15
			localparam i = _gv_i_1;
			wire b;
			assign b = INPUT_GEN[i].b_d[0];
			always @(*) begin : sv2v_autoblock_1
				reg signed [31:0] j;
				if (_sv2v_0)
					;
				for (j = 0; j < WIDTH; j = j + 1)
					begin : sv2v_autoblock_2
						reg a;
						a = INPUT_GEN[i].a_d[j];
						if (i == (WIDTH - 1)) begin
							if (j == (WIDTH - 1)) begin
								if (unsigned_d[i][1]) begin
									if (unsigned_d[i][0])
										ands_d[i][j] = a & b;
									else
										ands_d[i][j] = ~(a & b);
								end
								else if (unsigned_d[i][0])
									ands_d[i][j] = ~(a & b);
								else
									ands_d[i][j] = a & b;
							end
							else if (unsigned_d[i][1])
								ands_d[i][j] = a & b;
							else
								ands_d[i][j] = ~(a & b);
						end
						else if (j == (WIDTH - 1)) begin
							if (unsigned_d[i][0])
								ands_d[i][j] = a & b;
							else
								ands_d[i][j] = ~(a & b);
						end
						else
							ands_d[i][j] = a & b;
					end
			end
		end
		for (_gv_i_1 = 0; _gv_i_1 < WIDTH; _gv_i_1 = _gv_i_1 + 1) begin : I_HATE_QUARTUS_16
			localparam i = _gv_i_1;
			for (_gv_j_1 = 0; _gv_j_1 < (WIDTH - 1); _gv_j_1 = _gv_j_1 + 1) begin : I_HATE_QUARTUS_17
				localparam j = _gv_j_1;
				if (i == 0) begin : I_HATE_QUARTUS_1
					assign sums_d[i][j] = ands_d[i][j];
					assign carries_d[i][j] = (j == (WIDTH - 2) ? ^unsigned_d[0] : 1'b0);
				end
				else begin : I_HATE_QUARTUS_2
					full_adder_m fa(
						.a_i(sums_q[i - 1][j + 1]),
						.b_i(carries_q[i - 1][j]),
						.c_i(ands_d[i][j]),
						.y_o(sums_d[i][j]),
						.c_o(carries_d[i][j])
					);
				end
			end
			assign sums_d[i][WIDTH - 1] = ands_d[i][WIDTH - 1];
		end
		for (_gv_i_1 = 0; _gv_i_1 < WIDTH; _gv_i_1 = _gv_i_1 + 1) begin : I_HATE_QUARTUS_18
			localparam i = _gv_i_1;
			assign OUTPUT_GEN[i].y_d[i] = sums_d[i][0];
		end
		for (_gv_i_1 = 0; _gv_i_1 < (WIDTH - 1); _gv_i_1 = _gv_i_1 + 1) begin : I_HATE_QUARTUS_19
			localparam i = _gv_i_1;
			full_adder_m fa(
				.a_i(sums_q[WIDTH - 1][i + 1]),
				.b_i(carries_q[WIDTH - 1][i]),
				.c_i(final_carries[i]),
				.y_o(y_o[WIDTH + i]),
				.c_o(final_carries[i + 1])
			);
		end
	endgenerate
	assign final_carries[0] = (|unsigned_q[WIDTH - 1] ? 1'b0 : 1'b1);
	assign y_o[(2 * WIDTH) - 1] = (&unsigned_q[WIDTH - 1] ? final_carries[WIDTH - 1] : ~final_carries[WIDTH - 1]);
	initial _sv2v_0 = 0;
endmodule
