`timescale 1ns/1ps

module mul16 #(
    parameter int W = 16
) (
    input  logic           clk,    input  logic           rst,
    input  logic           req_valid,
    output logic           req_ready,
    input  logiclocalparam int CW = (W > 1) ? $clog2(W) : 1;
  localparam int LAST = W - 1;

  typedef enum logic [1:0] {IDLE, CALC, DONE} state_t;
  state_t state, state_next;

  logic [2*W-1:0] acc;     // tong tich luy
  logic [2*W-1:0] mcand;   // so bi nhan mo rong 2W bit
  logic [W-1:0]   mplier;  // so nhan W bit
  logic [CW-1:0]  cnt;     // bo dem so chu ky CALC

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
    input  logic [W-1:0]   b,
    output logic           resp_valid,
    input  logic           resp_ready,
    output logic [2*W-1:0] p
);
    localparam int CNT_W = (W <= 1) ? 1 : $clog2(W + 1);

    typedef enum logic [1:0] {
        IDLE = 2'd0,
        CALC = 2'd1,
        DONE = 2'd2
    } state_t;

    state_t state, state_next;

    logic [2*W-1:0]   acc, acc_next;
    logic [2*W-1:0]   mcand, mcand_next;
    logic [W-1:0]     mplier, mplier_next;
    logic [CNT_W-1:0] cnt, cnt_next;

    always_comb begin
        state_next  = state;
        acc_next    = acc;
        mcand_next  = mcand;
        mplier_next = mplier;
        cnt_next    = cnt;

        req_ready   = 1'b0;
        resp_valid  = 1'b0;

        case (state)
            IDLE: begin
                req_ready = 1'b1;
                if (req_valid) begin
                    acc_next    = '0;
                    mcand_next  = {{W{1'b0}}, a};
                    mplier_next = b;
                    cnt_next    = '0;
                    state_next  = CALC;
                end
            end

            CALC: begin
                acc_next    = mplier[0] ? (acc + mcand) : acc;
                mcand_next  = mcand << 1;
                mplier_next = mplier >> 1;
                cnt_next    = cnt + {{(CNT_W-1){1'b0}}, 1'b1};
                if (cnt == CNT_W'(W - 1)) begin
                    state_next = DONE;
                end
            end

            DONE: begin
                resp_valid = 1'b1;
                if (resp_ready) begin
                    state_next = IDLE;
                end
            end

            default: begin
                state_next = IDLE;
            end
        endcase
    end

    always_ff @(posedge clk) begin
        if (rst) begin
            state  <= IDLE;
            acc    <= '0;
            mcand  <= '0;
            mplier <= '0;
            cnt    <= '0;
        end else begin
            state  <= state_next;
            acc    <= acc_next;
            mcand  <= mcand_next;
            mplier <= mplier_next;
            cnt    <= cnt_next;
        end
    end

    assign p = acc;
endmodule
