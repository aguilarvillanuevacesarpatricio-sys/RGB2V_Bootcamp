/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_capaV (
    // 16 entradas individuales (RGB565)
    input RGB15, RGB14, RGB13, RGB12, RGB11, // Rojo (5 bits)
    input RGB10, RGB9,  RGB8,  RGB7,  RGB6,  RGB5, // Verde (6 bits)
    input RGB4,  RGB3,  RGB2,  RGB1,  RGB0,  // Azul (5 bits)

    // 8 salidas individuales (Canal V)
    output reg V7, V6, V5, V4, V3, V2, V1, V0
);

wire [7:0] R, G, B;
wire [4:0] r;
wire [5:0] g;
wire [4:0] b;

// Agrupación de las entradas individuales en los canales de color
assign r = {RGB15, RGB14, RGB13, RGB12, RGB11};
assign g = {RGB10, RGB9,  RGB8,  RGB7,  RGB6, RGB5};
assign b = {RGB4,  RGB3,  RGB2,  RGB1,  RGB0};

// Escalado a 8 bits
assign R = {r, r[4:2]};
assign G = {g, g[5:4]};
assign B = {b, b[4:2]};

always @(*) begin
    if (R >= G) begin
        if (R >= B) begin
            {V7, V6, V5, V4, V3, V2, V1, V0} = R;
        end else begin
            {V7, V6, V5, V4, V3, V2, V1, V0} = B;
        end
    end else begin
        if (G >= B) begin
            {V7, V6, V5, V4, V3, V2, V1, V0} = G;
        end else begin
            {V7, V6, V5, V4, V3, V2, V1, V0} = B;
        end
    end
end

endmodule
	
