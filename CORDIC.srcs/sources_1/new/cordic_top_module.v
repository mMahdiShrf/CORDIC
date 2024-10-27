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
`include "cordic_angles.vh"

module cordic_top_module #(
    parameter WORD_LENGTH = 32,
    parameter N_ITERATION = 5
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

    `define ATAN_LUT(i) ATAN_LUT_``i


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
            cordic_stage #(
                .i(i),                                     // Iteration index
                .WORD_LENGTH(WORD_LENGTH),                 // Bit width
                .ANGLE(ATAN_LUT(i))                        // Angle for this stage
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
