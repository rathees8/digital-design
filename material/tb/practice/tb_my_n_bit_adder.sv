module tb_my_n_bit_adder;
timeunit 1ns;
timeprecision 1ps;

localparam CLK_PERIOD = 10;
logic clk;
initial begin
    clk = 0;
    forever #(CLK_PERIOD/2) clk = ~clk;
end

localparam int N = 4;

logic [N-1:0] A, B, sum;
logic ci, co;

my_n_bit_adder #(.N(N)) dut (.*);

initial begin
    $dumpfile(`FST_PATH); $dumpvars;
    repeat (10) begin
        @(posedge clk);
        if (std::randomize(A, B, ci) == 0) $error("randomize failed");
    end
    A = 4'd5;
    B = 4'd10;
    ci = 0;
    #10
    A = 4'd12;
    B = 4'd7;
    ci = 0;
    #20
    A = 4'd2;
    B = 4'd4;
    ci = 0;
    #15
    A = 4'd3;
    B = 4'd13;
    ci = 0;
    #5
    $finish;
end
endmodule