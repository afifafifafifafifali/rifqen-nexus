// SPDX-FileCopyrightText: 2026 Afif Ali Saadman & Contributors
// SPDX-License-Identifier: CERN-OHL-S-2.0

`timescale 1ns / 1ps


module tb_main();
    reg clock = 0;
    always #5 clock = ~clock;
    reg [4:0]  raddr1_i;
    reg [4:0]  raddr2_i;
    wire [63:0] rdata1_o;
    wire [63:0] rdata2_o;
    reg        we_i;
    reg [4:0]  waddr_i;
    reg [63:0] wdata_i; 
    register_int test_regy(
            .clk_i(clock),
            .raddr1_i(raddr1_i),
            .raddr2_i(raddr2_i),
            .rdata1_o(rdata1_o),
            .rdata2_o(rdata2_o),
            .we_i(we_i),
            .waddr_i(waddr_i),
            .wdata_i(wdata_i)
    );
    initial begin
        $display("===== Rifqen Nexus Project Testbench =====");

        $display("This testbench will test: 1. Register unit of CPU (RISC-V)");
        $display("Verilator  sim is not required here");

        $display("Test 1: Write Test");
        we_i = 1;
        waddr_i = 5; wdata_i = 64'hDEAD_BEEF_0123_4567;
        #10;
        we_i = 0;
        raddr1_i = 5; 
        #10;
        $display("Register 5  should contain 0xDEADBEEF01234567; It contains: %h", rdata1_o);
        $display("Test 2: Reading register 5 by both ports");
        raddr1_i = 5; raddr2_i = 5;
        #10;
        $display("rdata1_o contains: %h \n rdata2_o contains: %h", rdata1_o, rdata2_o);
        $display("Test 3: Both ports, different registers");
        we_i = 1;
        waddr_i = 6; wdata_i = 64'haf1f;
        #10;
        we_i = 0;
        raddr1_i = 5; raddr2_i = 6;
        #10;
        $display("rdata1_o should contain 0xDEADBEEF01234567 \n rdata2_o should contain 0xaf1f");
        $display("rdata1_o: %h, rdata2_o: %h \n", rdata1_o,rdata2_o);
        $display("Test 4: Reading port 0");
        raddr1_i = 0;
        
        #10;
        $display("Port x0: %d", rdata1_o);
        $display("Test 5: Read operation are combinational");
        we_i = 1;
        waddr_i = 5; wdata_i = 64'hAAAA_AAAA_AAAA_AAAA;
        #10;
        waddr_i = 6; wdata_i = 64'hBBBB_BBBB_BBBB_BBBB;
        #10;
        we_i = 0;
        @(negedge clock);
        raddr1_i = 5; #1;
        if (rdata1_o == 64'hAAAA_AAAA_AAAA_AAAA) $display("PASS: port 1 read x5"); else $display("FAIL: port 1 read x5 = %h", rdata1_o);
        raddr1_i = 6; #1;
        if (rdata1_o == 64'hBBBB_BBBB_BBBB_BBBB) $display("PASS: port 1 read x6"); else $display("FAIL: port 1 read x6 = %h", rdata1_o);
        @(posedge clock);
        $display("Test 6: Writing to port x0");
        we_i = 1; waddr_i = 0; wdata_i = 64'hFFAD_FAFF_AFFA_FAFA;
        #10;
        we_i = 0;
        raddr1_i = 0; 
        #10;
        $display("Port x0 contains: %h", rdata1_o);
        $display("====ALL TESTS COMPLETED====");
        $finish;
    end
endmodule