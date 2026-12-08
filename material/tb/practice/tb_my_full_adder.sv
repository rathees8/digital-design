module tb_my_full_adder;
    timeunit 1ns;
    timeprecision 1ps;

    logic a, b, ci;
    logic sum, co;

    my_full_adder fa (.*);

    initial begin
        $dumpfile(`FST_PATH); $dumpvars;

        a = 0;
        b = 0;
        ci = 0;
        #10
        a = 0;
        b = 1;
        ci = 0;
        #10
        a = 0;
        b = 0;
        ci = 1;
        #20
        a = 1;
        b = 1;
        ci = 1;
        #10
        $finish;
    end
endmodule