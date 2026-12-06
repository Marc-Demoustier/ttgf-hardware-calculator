/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_marc_demoustier_calculator (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  localparam [1:0] ADD = 2'b00, SUB = 2'b01, MUL = 2'b10, DIV = 2'b11;

  wire [3:0] a = ui_in[3:0];
  wire [3:0] b = ui_in[7:4];
  wire [1:0] op = uio_in[1:0];

  // Four full adders. Watch carry[4:0] in the RTL waveform.
  wire [3:0] propagate = a ^ b;
  reg [4:0] carry;
  reg [3:0] sum;
  integer bit_index;
  always @* begin
    carry[0] = 1'b0;
    for (bit_index = 0; bit_index < 4; bit_index = bit_index + 1) begin
      sum[bit_index] = propagate[bit_index] ^ carry[bit_index];
      carry[bit_index + 1] = (a[bit_index] & b[bit_index]) |
                            (propagate[bit_index] & carry[bit_index]);
    end
  end

  wire [7:0] difference = {4'b0, a} - {4'b0, b};
  wire [7:0] product = a * b;
  wire zero_divisor = (b == 4'b0);
  wire [3:0] quotient = zero_divisor ? 4'b0 : a / b;

  reg [7:0] result;
  always @* begin
    case (op)
      ADD: result = {3'b0, carry[4], sum};
      SUB: result = difference;
      MUL: result = product;
      DIV: result = {4'b0, quotient};
      default: result = 8'b0;
    endcase
  end

  assign uo_out  = result;
  assign uio_out = {5'b0, (op == DIV) & zero_divisor, 2'b0};
  assign uio_oe  = 8'b0000_0100;

  wire _unused = &{ena, clk, rst_n, uio_in[7:2], 1'b0};

endmodule
