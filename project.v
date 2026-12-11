/*
 * Copyright (c) 2026 brendonsg
 * SPDX-License-Identifier: Apache-2.0
 */
`default_nettype none

// 2-bit adder with carry in/out
//   ui_in[1:0] = A, ui_in[3:2] = B, ui_in[4] = carry in
//   uo_out[1:0] = sum, uo_out[2] = carry out
module tt_um_brendonsg_two_bit_adder (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
  wire [1:0] a   = ui_in[1:0];
  wire [1:0] b   = ui_in[3:2];
  wire       cin = ui_in[4];
  wire [2:0] s   = {1'b0, a} + {1'b0, b} + {2'b00, cin};

  assign uo_out  = {5'b00000, s};
  assign uio_out = 8'h00;
  assign uio_oe  = 8'h00;

  wire _unused = &{ena, clk, rst_n, uio_in, ui_in[7:5], 1'b0};
endmodule
