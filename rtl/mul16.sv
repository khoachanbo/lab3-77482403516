`timescale 1ns/1ps

module mul16 #(
  parameter int W = 16
) (
  input  logic           clk,
  input  logic           rst,
  input  logic           req_valid,
  output logic           req_ready,
  input  logic [W-1:0]   a,
  input  logic [W-1:0]   b,
  output logic           resp_valid,
  input  logic           resp_ready,
  output logic [2*W-1:0] p
);

  localparam int CW = (W > 1) ? $clog2(W) : 1;
  localparam int LAST = W - 1;

  typedef enum logic [1:0] {IDLE, CALC, DONE} state_t;
  state_t state, state_next;

  logic [2*W-1:0] acc;
  logic [2*W-1:0] mcand;
  logic [W-1:0]   mplier;
  logic [CW-1:0]  cnt;

  // Bo dieu khien
  always_ff @(posedge clk) begin
    if (rst) begin
      state <= IDLE;
    end else begin
      state <= state_next;
    end
  end

  always_comb begin
    state_next = state;
    case (state)
      IDLE: begin
        if (req_valid) state_next = CALC;
      end
      CALC: begin
        if (cnt == LAST[CW-1:0]) state_next = DONE;
      end
      DONE: begin
        if (resp_ready) state_next = IDLE;
      end
      default: begin
        state_next = IDLE;
      end
    endcase
  end

  // Datapath dich-va-cong
  always_ff @(posedge clk) begin
    if (state == IDLE && req_valid) begin
      acc    <= '0;
      mcand  <= {{W{1'b0}}, a};
      mplier <= b;
      cnt    <= '0;
    end else if (state == CALC) begin
      if (mplier[0]) begin
        acc <= acc + mcand;
      end
      mcand  <= {mcand[2*W-2:0], 1'b0};
      mplier <= {1'b0, mplier[W-1:1]};
      cnt    <= cnt + {{(CW-1){1'b0}}, 1'b1};
    end
  end

  // Ngo ra
  assign req_ready  = (state == IDLE);
  assign resp_valid = (state == DONE);
  assign p          = acc;

endmodule
