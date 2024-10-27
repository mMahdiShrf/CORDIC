// cordic_angles.vh
`ifndef CORDIC_ANGLES_VH
`define CORDIC_ANGLES_VH

// Provide default values for ITERATIONS and WORD_LENGTH if not defined


`ifndef WORD_LENGTH
`define WORD_LENGTH 32
`endif



// Arctangent lookup table values in fixed-point Q2.30 format
// Each value is defined individually

localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_0  = `WORD_LENGTH'sd843314857;  // arctangent(2^-0) ? 0.785398163 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_1  = `WORD_LENGTH'sd497837829;  // arctangent(2^-1) ? 0.463647609 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_2  = `WORD_LENGTH'sd263043836;  // arctangent(2^-2) ? 0.244978663 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_3  = `WORD_LENGTH'sd133525159;  // arctangent(2^-3) ? 0.124354995 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_4  = `WORD_LENGTH'sd67021687;   // arctangent(2^-4) ? 0.062418810 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_5  = `WORD_LENGTH'sd33543516;   // arctangent(2^-5) ? 0.031239833 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_6  = `WORD_LENGTH'sd16775851;   // arctangent(2^-6) ? 0.015623729 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_7  = `WORD_LENGTH'sd8388437;    // arctangent(2^-7) ? 0.007812341 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_8  = `WORD_LENGTH'sd4194282;    // arctangent(2^-8) ? 0.003906230 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_9  = `WORD_LENGTH'sd2097149;    // arctangent(2^-9) ? 0.001953123 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_10 = `WORD_LENGTH'sd1048576;    // arctangent(2^-10) ? 0.000976562 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_11 = `WORD_LENGTH'sd524288;     // arctangent(2^-11) ? 0.000488281 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_12 = `WORD_LENGTH'sd262144;     // arctangent(2^-12) ? 0.000244141 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_13 = `WORD_LENGTH'sd131072;     // arctangent(2^-13) ? 0.000122070 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_14 = `WORD_LENGTH'sd65536;      // arctangent(2^-14) ? 0.000061035 radians
localparam signed [`WORD_LENGTH-1:0] ATAN_LUT_15 = `WORD_LENGTH'sd32768;      // arctangent(2^-15) ? 0.000030518 radians

`endif // CORDIC_ANGLES_VH
