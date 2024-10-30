`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/27/2024 03:42:51 PM
// Design Name: 
// Module Name: cordic_top_module
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module cordic_top_module #(
    parameter WORD_LENGTH = 16,
    parameter N_ITERATION = 6
    )(
    input  wire signed  [WORD_LENGTH - 1 : 0] x_in,
    input  wire signed  [WORD_LENGTH - 1 : 0] y_in,
    input  wire signed  [WORD_LENGTH - 1 : 0] z_in,
    output  wire  signed  [WORD_LENGTH - 1 : 0] x_out,
    output  wire signed  [WORD_LENGTH - 1 : 0] y_out,
    output  wire  signed  [WORD_LENGTH - 1 : 0] z_out,

    input wire clk,
    input wire rst

    );

    localparam [16*10-1:0] ATAN_LUT_PACKED = {
          16'sb0000000000011101,  // arctangent(2^-9)
          16'sb0000000000111001,  // arctangent(2^-8)
          16'sb0000000001110011,  // arctangent(2^-7)
          16'sb0000000011100101,  // arctangent(2^-6)
          16'sb0000000111001010,  // arctangent(2^-5)
          16'sb0000001110010100,  // arctangent(2^-4)
          16'sb0000011100100000,  // arctangent(2^-3)
          16'sb0000111000001001,  // arctangent(2^-2)
          16'sb0001101010010001,  // arctangent(2^-1)
          16'sb0010110100000000  // arctangent(2^-0)
    };

    wire signed [WORD_LENGTH - 1 : 0] x [0 : N_ITERATION];
    wire signed [WORD_LENGTH - 1 : 0] y [0 : N_ITERATION];
    wire signed [WORD_LENGTH - 1 : 0] z [0 : N_ITERATION];

    reg signed [WORD_LENGTH - 1 : 0] x_reg;
    reg signed [WORD_LENGTH - 1 : 0] y_reg;
    reg signed [WORD_LENGTH - 1 : 0] z_reg;


    // assigning the first stage inputs
    assign x[0] = x_in;
    assign y[0] = y_in;
    assign z[0] = z_in;






    genvar i;
    generate
        for(i = 0;i < N_ITERATION;i = i + 1) begin : cordic_stages

            localparam integer ANGLE_MSB = (WORD_LENGTH * (i + 1)) - 1;
            localparam integer ANGLE_LSB = ANGLE_MSB - (WORD_LENGTH - 1);

            // Extract the angle for this stage
            localparam signed [WORD_LENGTH-1:0] ANGLE = ATAN_LUT_PACKED[ANGLE_MSB:ANGLE_LSB];

            cordic_stage #(
                .i(i),                                     // Iteration index
                .WORD_LENGTH(WORD_LENGTH),                 // Bit width
                .ANGLE(ANGLE)                        // Angle for this stage
            ) stage_inst (
                .clk(clk),
                .rst(rst),
                .x_in(x[i]),
                .y_in(y[i]),
                .z_in(z[i]),
                .x_out(x[i+1]),
                .y_out(y[i+1]),
                .z_out(z[i+1])
            );
        end
    endgenerate

    assign x_out = x[N_ITERATION];
    assign y_out = y[N_ITERATION];
    assign z_out = z[N_ITERATION];
endmodule
