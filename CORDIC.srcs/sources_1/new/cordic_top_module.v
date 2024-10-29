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
    parameter WORD_LENGTH = 32,
    parameter N_ITERATION = 10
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

    localparam [32*16-1:0] ATAN_LUT_PACKED = {
        //arctan in the format of Q4.28
        32'sb00001100100100001111110110111011,  // arctangent(2^-0)
        32'sb00000111011010110001100111000010,  // arctangent(2^-1)
        32'sb00000011111010110111011011101110,  // arctangent(2^-2)
        32'sb00000010000011110101101110101110,  // arctangent(2^-3)
        32'sb00000001000011111101010111000110,  // arctangent(2^-4)
        32'sb00000000100000011111101010110000,  // arctangent(2^-5)
        32'sb00000000010000001111110101010000,  // arctangent(2^-6)
        32'sb00000000001000000111111010100010,  // arctangent(2^-7)
        32'sb00000000000100000011111101010001,  // arctangent(2^-8)
        32'sb00000000000010000001111110101001,  // arctangent(2^-9)
        32'sb00000000000001000000000000000000,  // arctangent(2^-10)
        32'sb00000000000000100000000000000000,  // arctangent(2^-11)
        32'sb00000000000000010000000000000000,  // arctangent(2^-12)
        32'sb00000000000000001000000000000000,  // arctangent(2^-13)
        32'sb00000000000000000100000000000000,  // arctangent(2^-14)
        32'sb00000000000000000010000000000000   // arctangent(2^-15)
    };

    wire signed [WORD_LENGTH - 1 : 0] x [0 : N_ITERATION];
    wire signed [WORD_LENGTH - 1 : 0] y [0 : N_ITERATION];
    wire signed [WORD_LENGTH - 1 : 0] z [0 : N_ITERATION];

    reg signed [WORD_LENGTH - 1 : 0] x_reg;
    reg signed [WORD_LENGTH - 1 : 0] y_reg;
    reg signed [WORD_LENGTH - 1 : 0] z_reg;


    // assigning the first stage inputs
    assign x[0] = x_reg;
    assign y[0] = y_reg;
    assign z[0] = z_reg;



    // reg for the first stage of pipeline
    always @ (posedge clk or posedge rst)
    begin
        if (rst == 1'b1)
        begin
            x_reg <= 0;
            y_reg <= 0;
            z_reg <= 0;
        end
        else
        begin
            x_reg <= x_in;
            y_reg <= y_in;
            z_reg <= z_in;
        end
    end


    genvar i;
    generate
        for(i = 0;i < N_ITERATION;i = i + 1) begin : cordic_stages

            localparam integer ANGLE_MSB = (32 * (N_ITERATION - i)) - 1;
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
