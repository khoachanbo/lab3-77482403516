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
