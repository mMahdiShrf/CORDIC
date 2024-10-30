`timescale 1ns / 1ps

module cordic_top_module_tb;

  // Parameters
  parameter WORD_LENGTH = 16;    // Adjusted to match the ATAN_LUT_PACKED scaling
  parameter N_ITERATION =  10;
  // Inputs
  reg signed [WORD_LENGTH - 1 : 0] x_in;
  reg signed [WORD_LENGTH - 1 : 0] y_in;
  reg signed [WORD_LENGTH - 1 : 0] z_in;
  reg clk;
  reg rst;

  // file variables 
  integer input_file;
  integer output_file;
  integer status;
  integer i;
  reg signed [WORD_LENGTH - 1 : 0] y;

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



    // Open the  input.txt file    
    input_file = $fopen("../../../test_data/inputs.txt", "r");

    if (input_file == 0) 
    begin
          $display("Error: Could not open inputs file.");
          $finish;
    end


    // Open the output.txt file
    output_file = $fopen("../../../test_data/outputs.txt", "w");

    if (input_file == 0) 
    begin
          $display("Error: Could not open outputs file.");
          $finish;
    end

    // Initialize Inputs
    x_in = 0;
    y_in = 0;
    z_in = 0;
    rst = 1;
    


    // Wait for a few clock cycles to release reset
    #20;
    rst = 0;


    while (!$feof(input_file)) 
    begin
      status = $fscanf(input_file, "%b\n", y );
        
      if (status != 0) 
      begin


          y_in = y; 
          x_in = 16'sb0000000100000000; 
          z_in = 16'sb0000000000000000;        
    
          // Wait for input to be registered
          #10;
    
          // Write the output value to the file
          $fwrite(output_file, "%b\n", z_out);
      
      end


    end


    // write to file for 10 more clocks

    for(i = 0; i < 9; i = i + 1)
    begin
      #10;

      // Write the output value to the file
      $fwrite(output_file, "%b\n", z_out);

    end

    $fclose(input_file);
    $fclose(output_file);

    // Finish simulation
    #100;
    $finish;
  end

endmodule
