`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/27/2024 09:36:17 AM
// Design Name: 
// Module Name: cordic_stage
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


module cordic_stage #(
    parameter i = 0,
    parameter WORD_LENGTH = 16,
    parameter  signed [WORD_LENGTH - 1: 0] ANGLE = 0
) (
    input  wire signed  [WORD_LENGTH - 1 : 0] x_in,
    input  wire signed  [WORD_LENGTH - 1 : 0] y_in,
    input  wire signed  [WORD_LENGTH - 1 : 0] z_in,
    output  reg  signed  [WORD_LENGTH - 1 : 0] x_out,
    output  reg  signed  [WORD_LENGTH - 1 : 0] y_out,
    output  reg  signed  [WORD_LENGTH - 1 : 0] z_out,

    input wire clk,
    input wire rst
    );


    reg signed [WORD_LENGTH - 1 : 0] x_next;
    reg signed [WORD_LENGTH - 1 : 0] y_next;
    reg signed [WORD_LENGTH - 1 : 0] z_next;

    //register
    always @(posedge clk or posedge rst) 
    begin
        if (rst) 
        begin
            x_out <= 0;
            y_out <= 0;
            z_out <= 0;
        end
        else
        begin
            x_out <= x_next;
            y_out <= y_next;
            z_out <= z_next;
        end
        
    end

    always @ (*)
    begin
        if (y_in == 0) begin
            x_next = x_in;
            y_next = y_in;
            z_next = z_in;
        end else if (y_in[WORD_LENGTH-1] == 1'b0)
            begin
                x_next = (x_in + (y_in>>>i));
                y_next = (y_in - (x_in>>>i));
                z_next = (z_in + ANGLE);
            end
            else
            begin
                x_next = (x_in - (y_in>>>i));
                y_next = (y_in + (x_in>>>i));
                z_next = (z_in - ANGLE);
             end

    end


endmodule
