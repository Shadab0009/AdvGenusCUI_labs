
module mult_32  (
    ovm,
    op_a,
    op_b,
    result,
    clk 
    );

/*
 *
 *  @(#) mult_32.v 15.1@(#)
 *  4/1/96  09:09:55
 *
 */

/*
 * Tiny DSP Multiplier
 * 
 * Tiny DSP,
 *  mimics some of the instruction set functionality of the
 *  TMS320 DSP family
 *
 * Author:  Mark A. Indovina
 *          Cadence Design Systems, Inc.
 *          CSD-IC Technology Laboratory
 *
 */

// fetch defines
`include "tdsp.h"

// types...
input               ovm;            // Overflow mode
input               clk;
input   [`MSB:0]    op_a,           // Input Operand A
                    op_b;           // input Operand B
output  [`HMSB:0]   result;         // Result Output Data

wire                ovm,            // Overflow mode
                    sign_a,
                    sign_b;
wire    [`MSB:0]    op_a,           // Input Operand A
                    op_b,           // input Operand B
                    ab_a,           // (unsigned) input Operand B
                    ab_b,           // (unsigned) input Operand B
                    tc_a,           // (2's comp) input Operand B
                    tc_b;           // (2's comp) input Operand B
wire    [34-1:0]   ab_result;      // (unsigned) Result Output Data

parameter PSAT = 32'h7fffffff;
parameter NSAT = 32'h80000000;

assign #1 sign_a = op_a[15] ;
assign #1 sign_b = op_b[15] ;
assign #1 tc_a = ((~op_a) + 1) ;
assign #1 tc_b = ((~op_b) + 1) ;
assign #1 ab_a = sign_a ?
            (ovm ? ((op_a == NSAT) ? PSAT : tc_a) : tc_a) : op_a ;
assign #1 ab_b = sign_b ?
            (ovm ? ((op_b == NSAT) ? PSAT : tc_b) : tc_b) : op_b ;

wire [17-1:0] sum;
wire [17-1:0] diff;

assign sum = ab_a + ab_b;
assign diff = ab_a - ab_b;

mult17x17 mult_17x17 (.clk(clk), .a(sum), .b(diff), .out1(ab_result));

wire [34-1:0] prod34;
assign #1 prod34 = (sign_a ^ sign_b) ? ((~ab_result) + 1) : ab_result ;
assign #1 result = prod34[33:2];

endmodule // mult_32

module mult17x17 (clk, a, b, out1);
input clk;
input [17-1:0] a,b;
output [34-1:0] out1;
reg [34-1:0] out1;

always @(posedge clk) begin
   out1 <= a * b;
end

endmodule

