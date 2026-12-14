`timescale 1ns/1ps

module tb_blinky;

    localparam int CLK_HZ   = 10;                        // small, so the sim is short
    localparam int BLINK_HZ = 1;
    localparam int LIMIT    = CLK_HZ / (2 * BLINK_HZ);   // 5

    logic clk = 0;
    logic rst_n;
    logic led;                                           // driven by the DUT only

    initial forever #5 clk = ~clk;

    blinky #(.CLK_HZ(CLK_HZ), .BLINK_HZ(BLINK_HZ)) dut (.*);

    int   cycles = 0, errors = 0, toggles = 0;
    logic led_prev;

    initial begin
        $dumpfile(`FST_PATH); $dumpvars;

        // reset
        rst_n = 0;
        repeat (2) @(posedge clk);
        @(negedge clk) rst_n = 1;

        // stimulus + checking
        led_prev = led;
        repeat (50) begin
            @(posedge clk); #1;
            cycles++;
            if (led !== led_prev) begin
                toggles++;
                if (cycles != LIMIT) begin
                    errors++;
                    $display("FAIL: toggle after %0d cycles, expected %0d", cycles, LIMIT);
                end
                cycles   = 0;
                led_prev = led;
            end
        end

        // report
        if (errors == 0 && toggles > 0) $display("PASS: %0d toggles", toggles);
        else                            $display("FAIL: %0d errors, %0d toggles", errors, toggles);

        $finish;
    end
endmodule