// SPDX-FileCopyrightText: 2026 Afif Ali Saadman & Contributors
// SPDX-License-Identifier: CERN-OHL-S-2.0
`timescale 1ns / 1ps


module tb_main();
    reg clock = 0;
    always #5 clock = ~clock;
    reg         rst_ni;
    reg         stall_i;
    reg         redirect_i;
    reg  [63:0] redirect_pc_i;
    reg         compressed_i;
    wire [63:0] pc_o;
    register_pc test_pc(
            .clk_i(clock),
            .rst_ni(rst_ni),
            .stall_i(stall_i),
            .redirect_i(redirect_i),
            .redirect_pc_i(redirect_pc_i),
            .compressed_i(compressed_i),
            .pc_o(pc_o)
    );
    initial begin
        $display("===== Rifqen Nexus Project Testbench =====");
        rst_ni = 0; stall_i = 0; redirect_i = 0; redirect_pc_i = 0; compressed_i = 0;

        $display("Test 1: Reset gives the boot address");
        #10;
        if(pc_o !== 64'h0000_0000_0000_1000) begin
            $display("FAIL");
        end else begin $display("PASS"); end;

        $display("Test 2: Steps by 4");
        rst_ni = 1;
        #10;
        if(pc_o !== 64'h0000_0000_0000_1004) begin
            $display("FAIL");
        end else begin $display("PASS"); end;
        #10;
        if(pc_o !== 64'h0000_0000_0000_1008) begin
            $display("FAIL");
        end else begin $display("PASS"); end;
        #10;
        if(pc_o !== 64'h0000_0000_0000_100C) begin
            $display("FAIL");
        end else begin $display("PASS"); end;

        $display("Test 3: Compressed steps by 2");
        compressed_i = 1;
        #10;
        if(pc_o !== 64'h0000_0000_0000_100E) begin
            $display("FAIL");
        end else begin $display("PASS"); end;
        #10;
        if(pc_o !== 64'h0000_0000_0000_1010) begin
            $display("FAIL");
        end else begin $display("PASS"); end;
        compressed_i = 0;

        $display("Test 4: Redirect loads the target");
        redirect_i = 1; redirect_pc_i = 64'h0000_0000_8000_0000;
        #10;
        redirect_i = 0;
        if(pc_o !== 64'h0000_0000_8000_0000) begin
            $display("FAIL");
        end else begin $display("PASS"); end;
        #10;
        if(pc_o !== 64'h0000_0000_8000_0004) begin
            $display("FAIL");
        end else begin $display("PASS"); end;

        $display("Test 5: Stall holds, redirect beats stall");
        stall_i = 1;
        #10;
        if(pc_o !== 64'h0000_0000_8000_0004) begin
            $display("FAIL");
        end else begin $display("PASS"); end;
        #10;
        if(pc_o !== 64'h0000_0000_8000_0004) begin
            $display("FAIL");
        end else begin $display("PASS"); end;
        redirect_i = 1; redirect_pc_i = 64'h0000_0000_9000_0000;
        #10;
        redirect_i = 0; stall_i = 0;
        if(pc_o !== 64'h0000_0000_9000_0000) begin
            $display("FAIL");
        end else begin $display("PASS"); end;
        $display("===ALL TESTS FINISHED===");
        $finish;
    end
endmodule
