// SPDX-FileCopyrightText: 2026 Afif Ali Saadman & Contributors
// SPDX-License-Identifier: CERN-OHL-S-2.0
`timescale 1ns / 1ps


module tb_main();
    reg clock = 0;
    always #5 clock = ~clock;
    reg [4:0]  raddr1_i;
    reg [4:0]  raddr2_i;
    reg [4:0]  raddr3_i;
    wire [63:0] rdata1_o;
    wire [63:0] rdata2_o;
    wire [63:0] rdata3_o;
    reg        we_i;
    reg [4:0]  waddr_i;
    reg [63:0] wdata_i; 
    register_float test_regy(
            .clk_i(clock),
            .raddr1_i(raddr1_i),
            .raddr2_i(raddr2_i),
            .raddr3_i(raddr3_i),
            .rdata1_o(rdata1_o),
            .rdata2_o(rdata2_o),
            .rdata3_o(rdata3_o),
            .we_i(we_i),
            .waddr_i(waddr_i),
            .wdata_i(wdata_i)
    );
    initial begin
        $display("===== Rifqen Nexus Project Testbench =====");
        $display("Test 1: f0 acts like a normal register");
        we_i = 1; waddr_i = 0; wdata_i = $realtobits(3.14159265358979);
        #10;
        we_i = 0; raddr1_i = 0;
        #10;
        if(rdata1_o === $realtobits(3.14159265358979)) begin $display("PASS"); end else begin $display("FAILED"); end;

        $display("Test 2: Reading 3 ports at once");
        we_i = 1; waddr_i = 1; wdata_i = $realtobits(1.0);
        #10;
        waddr_i = 2; wdata_i = $realtobits(2.5);
        #10;
        waddr_i = 3; wdata_i = $realtobits(-1.5);
        #10;
        we_i = 0; raddr1_i = 1; raddr2_i = 2; raddr3_i = 3;
        #10;
        if(rdata1_o !== $realtobits(1.0) || rdata2_o !== $realtobits(2.5) || rdata3_o !== $realtobits(-1.5)) begin
            $display("FAIL");
        end else begin $display("PASS"); end;
        $display("Test 3: Full 64bit length");
        we_i = 1; waddr_i = 4; wdata_i = 64'hFFFF_FFFF_3F80_0000;
        #10;
        waddr_i = 5; wdata_i = 64'h8000_0000_0000_0000;
        #10;
        waddr_i = 6; wdata_i = 64'h7FF8_0000_0000_0000; // NaN
        #10;
        we_i = 0; raddr1_i = 4; raddr2_i = 5; raddr3_i = 6;
        #10;
        if(rdata1_o !== 64'hFFFF_FFFF_3F80_0000 || rdata2_o !== 64'h8000_0000_0000_0000 || rdata3_o !== 64'h7FF8_0000_0000_0000) begin
            $display("FAIL");
        end else begin $display("PASS"); end;

        $display("Test 4: Write enable low");
        we_i = 1; waddr_i = 8; wdata_i = $realtobits(2.0);
        #10;
        we_i = 0; waddr_i = 8; wdata_i = $realtobits(1.0);
        #10;
        raddr1_i = 8;
        #10;
        if(rdata1_o !== $realtobits(2.0)) begin
            $display("FAIL");
        end else begin $display("PASS"); end;

        $display("Test 5: Neighbours untouched");
        we_i = 1; waddr_i = 9; wdata_i = $realtobits(0.1);
        #10;
        waddr_i = 11; wdata_i = $realtobits(1.0);
        #10;
        waddr_i = 10; wdata_i = $realtobits(2.0);
        #10;
        we_i = 0; raddr1_i = 9; raddr2_i = 10; raddr3_i = 11;
        #10;
        if(rdata1_o !== $realtobits(0.1) || rdata2_o !== $realtobits(2.0) || rdata3_o !== $realtobits(1.0)) begin
            $display("FAIL");
        end else begin $display("PASS"); end;
        $display("===ALL TESTS FINISHED===");
        $finish;
    end
endmodule