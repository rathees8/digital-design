module my_n_bit_adder 
#(
    parameter N
)(
    input logic [N-1:0] A,
    input logic [N-1:0] B,
    input logic ci,
    output logic [N-1:0] sum,
    output logic co
);

logic [N:0] C;
assign C[0] = ci;
assign co = C[N];

generate 
    for (genvar i=0;i<N;i++) begin
        my_full_adder dut (
            .a(A[i  ]),
            .b(B[i  ]),
            .ci(C[i  ]),
            .co(C[i+1]),
            .sum(sum[i])
        );
    end
endgenerate
endmodule 