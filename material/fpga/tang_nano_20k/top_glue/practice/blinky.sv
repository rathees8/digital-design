`timescale 1ns / 1ps
`default_nettype none

// blinky: LED0 blinks at 1 Hz; hold S1 to reset
module board_glue (
    input  wire       clk,
    input  wire       rst,
    input  wire [1:0] btn,
    output logic[5:0] led,
    input  wire       rx,
    output logic      tx,
    output logic[5:0] gpio_o,
    output logic[5:0] gpio_oe,
    input  wire [5:0] gpio_i
);

  logic blink;

  blinky u_dut (                     // no #( ): defaults = 54 MHz, 1 Hz
    .clk   (clk),
    .rst_n (~(rst | btn[0])),        // board reset OR S1 pressed → reset
    .led   (blink)
  );

  always_comb begin
    {led, tx, gpio_o, gpio_oe} = '0; // everything off by default
    led[0] = blink;
  end
endmodule