`timescale 1ns/1ps
// =============================================================
// Bo nhan W x W bit, giao tiep valid/ready. Dac ta: doc/dac-ta.md
//
// Lab 3        : phan khai bao cong co loi. Sua khi cong cu bao loi
//                va doi chieu voi bang cong trong dac ta.
// Lab bo nhan  : khai bao trang thai, thanh ghi va viet than module.
// =============================================================
module mul16 #(
    parameter int W = 16
) (
    input  wire            clk,
    input  wire            reset,
    // phia yeu cau
    input  wire            req_valid,
    output reg             req_ready,
    input  wire  [W:0]     a,
    input  wire  [W-1:0]   b
    // phia ket qua
    output reg             resp_valid,
    input  wire            resp_ready,
    output reg   [W-1:0]   prod
);
    // TODO (lab bo nhan): kieu enum cho 3 trang thai, bien state va state_next

    // TODO (lab bo nhan): khai bao 4 thanh ghi cua datapath theo bang
    //                        "Thanh ghi" trong dac ta (ten, do rong)

    // ===== TAM THOI: gan hang so de bien dich duoc. Xoa o lab bo nhan. =====
    assign req_ready  = 1'b0;
    assign resp_valid = 1'b0;
    assign prod       = '0;
endmodule
