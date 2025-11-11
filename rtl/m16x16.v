/******************************************************************
   Module: m16x16
*****************************************************************/
module m16x16 (a, b,clk, y);
input clk;
input [15:0] a;
input [15:0] b;
output [31:0] y;

reg [31:0] pipe ;

//assign y = a * b; ## Making it pipeline code below.
always @(posedge clk)
  pipe = a * b;
  
assign y = pipe ;

endmodule 
