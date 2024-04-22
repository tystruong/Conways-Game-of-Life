// Import BaseJump STL modules for the datapath
  `include "bsg_mux.sv"
  `include "bsg_adder_cin.sv"
  `include "bsg_dff_en.sv"

module gcd
  ( input               clk_i
  , input               reset_i

  , input        [31:0] exp_i
  , input               v_i
  , output              ready_o

  , output logic [31:0] data_o
  , output logic        v_o
  , input               yumi_i

  // Adding input and output logics from data path drawing with an 8-bit selector
  , input logic [63:0] data_i
  , input [31:0] inA
  , input [63:32] inB
  , input [7:0] select_i
  , output [31:0] outA
  , output [63:32] outB
  , output logic [63:0] outY
  );

  typedef enum logic [1:0] {eWAIT, eBUSY, eDONE} state_e;

  state_e  state_n, state_r;

  logic [31:0] exp_n, exp_r;
  logic [31:0] data_n, data_r;

  assign ready_o = state_r == eWAIT;
  assign     v_o = state_r == eDONE;

  // Datapath using BaseJump STL modules
  bsg_mux #(64, 32) mux_inst (
    .clk(clk_i),
    .reset(reset_i),
    .sel(select_i),
    .in0(inA),
    .in1(inB),
    .out(outA)
  );

  bsg_adder_cin adder_inst (
    .a(outA),
    .b(outB),
    .cin(1'b0),
    .sum(outB)
  );

  bsg_dff_en dff_inst (
    .clk(clk_i),
    .rst_n(~reset_i),
    .en(1'b1),
    .in(data_i),
    .out(data_o)
  );

  // Combination logic to define the three states
  always_comb
    begin
      state_n = state_r;
      if (ready_o & v_i) begin
        state_n = eBUSY;
      end else if ((state_r == eBUSY) & (exp_n == 32'b0)) begin
        state_n = eDONE;
      end else if (v_o & yumi_i) begin
        state_n = eWAIT;
      end
    end

  // Sequential logic to define the states
  always_ff @(posedge clk_i)
    begin
      if (reset_i)
          state_r <= eWAIT;
      else
          state_r <= state_n;
    end

  assign exp_n = (ready_o & v_i) ? exp_i : 
                    (state_r == eBUSY) ? exp_r - 1'b1 : exp_r;

  assign data_n = (ready_o & v_i) ? 32'b1 :
                    (state_r == eBUSY) ? data_r * 2 : data_r;

  always_ff @(posedge clk_i)
    begin
      exp_r  <= exp_n;
      data_r <= data_n;
    end

  assign data_o = data_r;

endmodule

