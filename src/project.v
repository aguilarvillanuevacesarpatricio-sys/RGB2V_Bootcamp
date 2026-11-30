/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_capaV
#(parameter profundidad = 8)

( 
input [15:0] RGB,

output reg [profundidad-1:0] V
 );
 
wire [7:0] R, G, B;
wire [4:0] r;
wire [5:0] g;
wire [4:0] b;

assign b = RGB [4:0];
assign g = RGB [10:5];
assign r = RGB [15:11];

assign R = {r, r[4:2]};
assign G = {g, g[5:4]};
assign B = {b, b[4:2]};
 
 always@(*)
  begin
	if (R >= G) begin
		if (R >= B) begin
			V = R;
		end else begin
			V = B;
		end
	end else begin
		if (G >= B) begin
			V = G;
		end else begin
			V = B;
		end
	end
	
  end
endmodule 
