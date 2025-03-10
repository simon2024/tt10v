/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_simon2024_c_element_top (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);


  // All output pins must be assigned. If not used, assign to 0.
  assign uo_out[1]  = ui_in[1] + uio_in[1];  // Example: ou_out is the sum of ui_in and uio_in
  assign uo_out[2]  = ui_in[2] + uio_in[2];  // Example: ou_out is the sum of ui_in and uio_in
  assign uo_out[3]  = ui_in[3] + uio_in[3];  // Example: ou_out is the sum of ui_in and uio_in
  assign uo_out[4]  = ui_in[4] + uio_in[4];  // Example: ou_out is the sum of ui_in and uio_in
  assign uo_out[5]  = ui_in[5] + uio_in[5];  // Example: ou_out is the sum of ui_in and uio_in
  //assign uo_out[6]  = ui_in[6] + uio_in[6];  // Example: ou_out is the sum of ui_in and uio_in
  //assign uo_out[7]  = ui_in[7] + uio_in[7];  // Example: ou_out is the sum of ui_in and uio_in
  //assign uio_out = 0;
  assign uio_oe  = 0;

  compound_c_element cel1(
    .a(ui_in[0]),
    .b(ui_in[1]),
    .out(uo_out[0])
  );

  wire [15:0] invc_out;
  inverter_chain_counter invc1(
    .enable(ui_in[2]),
    .reset(~rst_n),
    .count(invc_out)
  );

  assign uio_out[7:0] = invc_out[15:8];

    // Doesn't pass drc check, next time will figure out
    //inv4 inv(.A(uio_in[7]), .Y(uo_out[7]));
    //sky130_inv inv(.A(uio_in[7]), .Y(uo_out[7]));
    assign uo_out[7] = 0;

  celem c1(.A(uio_in[6]), .B(uio_in[7]), .Y(uo_out[6]));

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, clk, rst_n, uio_in[0], invc_out[15:8], 1'b0};

endmodule
