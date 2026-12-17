// SPDX-FileCopyrightText: 2026 Afif Ali Saadman & Contributors
// SPDX-License-Identifier: CERN-OHL-S-2.0
`timescale 1ns / 1ps

module main (
  input  logic        clk_i,
  input  logic [4:0]  raddr1_i,
  input  logic [4:0]  raddr2_i,
  output logic [63:0] rdata1_o,
  output logic [63:0] rdata2_o,
  input  logic        we_i,
  input  logic [4:0]  waddr_i,
  input  logic [63:0] wdata_i
);

register_int u_regfile_int (
  .clk_i    (clk_i),
  .raddr1_i (raddr1_i),
  .raddr2_i (raddr2_i),
  .rdata1_o (rdata1_o),
  .rdata2_o (rdata2_o),
  .we_i     (we_i),
  .waddr_i  (waddr_i),
  .wdata_i  (wdata_i)
);

endmodule
