module my_full_adder (
    input logic a, b, ci,
    output logic sum, co
);
    assign sum = a ^ b ^ ci;
    assign co =  (a & b) | (ci & (a ^ b));
endmodule