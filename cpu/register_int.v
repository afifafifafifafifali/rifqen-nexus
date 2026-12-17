// SPDX-FileCopyrightText: 2026 Afif Ali Saadman & Contributors
// SPDX-License-Identifier: CERN-OHL-S-2.0
`timescale 1ns / 1ps

// All references can be found at: https://docs.riscv.org/reference/isa/v20260120

// This module represents a register file consisting of 32 64bit unsigned integers/registers ranging from x0 to x31. The pc register, lives inside the program counter. 
module register_int (
  input  logic        clk_i,
  input  logic [4:0]  raddr1_i,
  input  logic [4:0]  raddr2_i,
  output logic [63:0] rdata1_o,
  output logic [63:0] rdata2_o,
  input  logic        we_i,
  input  logic [4:0]  waddr_i,
  input  logic [63:0] wdata_i
);

reg [63:0]  intregfile [0:31];

always @(posedge clk_i) begin
  if (we_i == 1) begin
    if(waddr_i == 0) begin
       // Do nothing, it is pointless :D
    end else begin
      intregfile[waddr_i] <= wdata_i;
    end
  end 

end

assign rdata1_o = (raddr1_i == 0) ? 64'd0 : intregfile[raddr1_i];
assign rdata2_o = (raddr2_i == 0) ? 64'd0 : intregfile[raddr2_i];
endmodule
