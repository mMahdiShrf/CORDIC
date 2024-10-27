`timescale 1ns / 1ps

module cordic_stage_tb;

  // Parameters
  parameter WORD_LENGTH = 32;
  parameter i = 1; // Iteration index for the CORDIC stage
  parameter signed [WORD_LENGTH - 1:0] ANGLE = 32'sd10; // Example angle value in fixed-point representation

  // Inputs
  reg signed [WORD_LENGTH - 1:0] x_in;
  reg signed [WORD_LENGTH - 1:0] y_in;
  reg signed [WORD_LENGTH - 1:0] z_in;
  reg clk;
  reg rst;

  // Outputs
  wire signed [WORD_LENGTH - 1:0] x_out;
  wire signed [WORD_LENGTH - 1:0] y_out;
  wire signed [WORD_LENGTH - 1:0] z_out;

  // Instantiate the Unit Under Test (UUT)
  cordic_stage #(
    .i(i),
    .WORD_LENGTH(WORD_LENGTH),
    .ANGLE(ANGLE)
  ) uut (
    .x_in(x_in),
    .y_in(y_in),
    .z_in(z_in),
    .x_out(x_out),
    .y_out(y_out),
    .z_out(z_out),
    .clk(clk),
    .rst(rst)
  );

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Clock period of 10ns (100MHz)
  end

  // Test sequence
  initial begin
    // Initialize Inputs
    x_in = 0;
    y_in = 0;
    z_in = 0;
    rst = 1;

    // Wait for a few clock cycles
    #20;
    rst = 0;

    // Apply first test vector
    // Example: x_in = 1.0, y_in = 0.0, z_in = 0.0 in Q1.31 format
    x_in = 32'sd30; // 1.0 * 2^30
    y_in = 32'sd20;
    z_in = 32'sd0;
    #10; // Wait for one clock cycle

    // Display outputs
    $display("Time: %0t ns", $time);
    $display("x_out: %d", x_out);
    $display("y_out: %d", y_out);
    $display("z_out: %d", z_out);

    // Apply second test vector
    // Example: x_in = 0.0, y_in = 1.0, z_in = 0.0
    x_in = 32'sd30;
    y_in = -32'sd10; // 1.0 * 2^30
    z_in = 32'sd0;
    #10;

    // Display outputs
    $display("Time: %0t ns", $time);
    $display("x_out: %d", x_out);
    $display("y_out: %d", y_out);
    $display("z_out: %d", z_out);


    // Finish simulation after some time
    #100;
    $finish;
  end

endmodule
