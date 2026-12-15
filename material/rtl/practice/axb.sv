module axb #(
    parameter W=8
)(
    input logic clk, rstn,
    input logic [W-1:0] a, x, b,
    output logic [W-1:0] y  
);
    logic [W-1:0] mul, sum, b_1;
    always_ff @(posedge clk) begin
        if (!rstn) {mul, sum} <= '0;
        else begin
            mul <=  $signed(a) * $signed(x);
            b_1 <= b;
            sum <= $signed(mul) + $signed(b_1);
        end
    end
    always_comb y = sum;
endmodule