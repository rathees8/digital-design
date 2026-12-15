`timescale 1ns/1ps

module tb_axb;
    localparam W = 8;
    logic [W-1:0] a, x, b, y, y_exp;
    logic clk=0, rstn=0;

    initial forever #1 clk = ~clk;

    axb #(.W(W)) axb (.*);

    initial begin
        $dumpfile(`FST_PATH);$dumpvars();
        @(posedge clk) rstn = 1;
        @(posedge clk) a=0; x=0; b=0;
        @(posedge clk) a=2; x=5; b=3;
        @(posedge clk) a=3; x=3; b=2;
        repeat (10) begin 
            #1ps 
            a = W'($urandom);
            x = W'($urandom);
            b = W'($urandom);
            y_exp = $signed(a) * $signed(x) + $signed(b);
            repeat (2) @(posedge clk); 
            assert (y == y_exp) $display("OK");
            else $error("y:%d, y_exp:%d", y, y_exp);
        end 
        $finish();
    end
endmodule