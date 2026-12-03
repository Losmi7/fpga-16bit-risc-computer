module enemy_sprite (
    input  wire [10:0] pixel_x,
    input  wire [9:0]  pixel_y,

    input  wire [10:0] enemy_x,
    input  wire [9:0]  enemy_y,

    output reg         enemy_pixel
);

    wire [5:0] local_x;
    wire [4:0] local_y;

    assign local_x = pixel_x - enemy_x;
    assign local_y = pixel_y - enemy_y;

    always @(*) begin

        enemy_pixel = 1'b0;

        if (
            pixel_x >= enemy_x &&
            pixel_x < enemy_x + 11'd40 &&
            pixel_y >= enemy_y &&
            pixel_y < enemy_y + 10'd24
        ) begin

            // Space-Invaders-like jednostavan sprite
            if (
                // gornja antena
                ((local_y >= 2)  && (local_y < 5) &&
                 ((local_x >= 10 && local_x < 14) ||
                  (local_x >= 26 && local_x < 30))) ||

                // glava
                ((local_y >= 5)  && (local_y < 9) &&
                 (local_x >= 6)  && (local_x < 34)) ||

                // oci / telo
                ((local_y >= 9)  && (local_y < 13) &&
                 ((local_x >= 2 && local_x < 12) ||
                  (local_x >= 16 && local_x < 24) ||
                  (local_x >= 28 && local_x < 38))) ||

                // sredina tela
                ((local_y >= 13) && (local_y < 17) &&
                 (local_x >= 2)  && (local_x < 38)) ||

                // noge
                ((local_y >= 17) && (local_y < 21) &&
                 ((local_x >= 6 && local_x < 14) ||
                  (local_x >= 26 && local_x < 34))) ||

                // krajevi nogu
                ((local_y >= 21) && (local_y < 24) &&
                 ((local_x >= 2 && local_x < 8) ||
                  (local_x >= 32 && local_x < 38)))
            )
                enemy_pixel = 1'b1;

        end
    end

endmodule