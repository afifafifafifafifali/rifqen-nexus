// SPDX-FileCopyrightText: 2026 Afif Ali Saadman & Contributors
// SPDX-License-Identifier: CERN-OHL-S-2.0
`timescale 1ns / 1ps

// All references can be found at: https://docs.riscv.org/reference/isa/v20260120
// This module represents a floating-point register file of 32 registers (f0 to f31), each holding a raw 64-bit value (FLEN=64, F and D extensions). Unlike x0 in the integer file, f0 is a normal register. NaN-boxing of narrower values is handled by the FPU, not by this file.
module register_float (
  input  logic        clk_i,
  input  logic [4:0]  raddr1_i,
  input  logic [4:0]  raddr2_i,
  input  logic [4:0]  raddr3_i,
  output logic [63:0] rdata1_o,
  output logic [63:0] rdata2_o,
  output logic [63:0] rdata3_o,
  input  logic        we_i,
  input  logic [4:0]  waddr_i,
  input  logic [63:0] wdata_i
);

reg [63:0]  floatregfile [0:31];

always @(posedge clk_i) begin
  if (we_i == 1) begin
    
      floatregfile[waddr_i] <= wdata_i;
    
  end 

end

assign rdata1_o =  floatregfile[raddr1_i];
assign rdata2_o =  floatregfile[raddr2_i];
assign rdata3_o =  floatregfile[raddr3_i];
endmodule
