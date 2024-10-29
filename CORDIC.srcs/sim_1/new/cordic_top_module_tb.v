`timescale 1ns / 1ps

module cordic_top_module_tb;

  // Parameters
  parameter WORD_LENGTH = 32;    // Adjusted to match the ATAN_LUT_PACKED scaling
  parameter N_ITERATION = 10;

  // Inputs
  reg signed [WORD_LENGTH - 1 : 0] x_in;
  reg signed [WORD_LENGTH - 1 : 0] y_in;
  reg signed [WORD_LENGTH - 1 : 0] z_in;
  reg clk;
  reg rst;

  // Outputs
  wire signed [WORD_LENGTH - 1 : 0] x_out;
  wire signed [WORD_LENGTH - 1 : 0] y_out;
  wire signed [WORD_LENGTH - 1 : 0] z_out;

  // Instantiate the Unit Under Test (UUT)
  cordic_top_module #(
    .WORD_LENGTH(WORD_LENGTH),
    .N_ITERATION(N_ITERATION)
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
    forever #5 clk = ~clk; // 100 MHz clock (toggle every 5 ns)
  end

  // Test sequence
  initial begin
    // Initialize Inputs
    x_in = 0;
    y_in = 0;
    z_in = 0;
    rst = 1;
    


    // Wait for a few clock cycles to release reset
    #20;
    rst = 0;

    // Apply test inputs
    // Test 1: Vectoring mode, input vector at 45 degrees
    // x_in = cos(45°) = 0.7071
    // y_in = sin(45°) = 0.7071
    // In Q4.28 format, scaling factor is 2^28 = 268,435,456
    // Scaled values: 0.7071 * 2^28 ? 190,887,435

    y_in = 32'b11100010110100101111011000100111; // 0.7071 in Q4.28 format
    x_in = 32'b00010000000000000000000000000000; // 0.7071 in Q4.28 format
    z_in = 32'b0;         // Initial z_in for vectoring mode

    // Wait for input to be registered
    #10;

    // Wait for the pipeline latency
    #((N_ITERATION + 1 ) * 10); // Each clock cycle is 10 ns

    // Display outputs
    $display("Time: %0t ns", $time);
    $display("x_out: %d", x_out);
    $display("y_out: %d", y_out);
    $display("z_out: %d", z_out);



    // Finish simulation
    #100;
    $finish;
  end

endmodule
