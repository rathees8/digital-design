class Random_num #(WIDTH);
    rand bit signed [WIDTH-1:0] num;
endclass

class Random_sel;
    rand bit [2:0] num;
    constraint c {num inside {[0:4]};}
endclass

module tb_my_alu;
timeunit 1ns;
timeprecision 1ps;
logic clk = 0;
localparam CLK_PERIOD = 10;

initial begin 
    forever #(CLK_PERIOD/2) clk = ~clk;
end

localparam WIDTH = 8;
logic [2:0] sel;
logic signed [WIDTH-1:0] A,B,C;
logic Z;

my_alu #(.WIDTH(WIDTH)) dut (.*);

Random_num #(.WIDTH(WIDTH)) A_r, B_r;
Random_sel sel_r;

initial begin 
    $dumpfile(`FST_PATH); $dumpvars;
    repeat(10) begin
        @(posedge clk);
        A_r = new();
        A_r.randomize();
        B_r = new();
        B_r.randomize();
        sel_r = new();
        sel_r.randomize();
        
        A = A_r.num;
        B = B_r.num;
        sel = sel_r.num;
    end
$finish;
end
endmodule