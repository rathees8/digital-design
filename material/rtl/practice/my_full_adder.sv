module my_full_adder (
    input logic a, b, ci,
    output logic sum, co
);
    always_comb begin
        sum = a ^ b ^ ci;
        co = (a & b) | ci & (a ^ b);
    end
endmodule