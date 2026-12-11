/*
 * Copyright (c) 2026 Brendon Choo
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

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

  // ui_in[1:0] = A, ui_in[3:2] = B.
  // Extend both operands to 3 bits so the carry-out is preserved.
  wire [2:0] sum;
  assign sum = {1'b0, ui_in[1:0]} + {1'b0, ui_in[3:2]};

  // uo_out[2:0] = {carry, sum[1:0]}; all other outputs are zero.
  assign uo_out  = {5'b00000, sum};
  assign uio_out = 8'b00000000;
  assign uio_oe  = 8'b00000000;

  // Clock, reset, enable, and bidirectional inputs are unused.
  wire _unused = &{ena, clk, rst_n, uio_in, 1'b0};

endmodule

`default_nettype wire
