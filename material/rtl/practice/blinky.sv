module blinky #(
    parameter int CLK_HZ   = 54_000_000,
    parameter int BLINK_HZ = 1
) (
    input  logic clk,
    input  logic rst_n,
    output logic led
);
    localparam int LIMIT = CLK_HZ/(2*BLINK_HZ);
    localparam int W = $clog2(LIMIT);

    logic [W-1:0] count;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= '0;
            led   <= 1'b0;
        end else if (count == W'(LIMIT - 1)) begin
            count <= '0;
            led   <= ~led;
        end else begin
            count <= count + 1'b1;
        end
    end

endmodule