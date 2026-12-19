module register_pc (
  input  logic        clk_i,
  input  logic        rst_ni,
  input  logic        stall_i,
  input  logic        redirect_i,
  input  logic [63:0] redirect_pc_i,
  input  logic        compressed_i,
  output logic [63:0] pc_o
);

localparam [63:0] BOOT_ADDR = 64'h0000_0000_0000_1000; // My SoC, My rules
reg [63:0] pc;
always @(posedge clk_i) begin
  if (rst_ni == 0) begin
    pc <= BOOT_ADDR;
  end else if (redirect_i == 1) begin
    pc <= redirect_pc_i;
  end else if (stall_i == 1) begin
    pc <= pc;
  end else if (compressed_i == 1) begin
    pc <= pc + 64'd2;
  end else begin
    pc <= pc + 64'd4;
  end
end

assign pc_o = pc;
endmodule

