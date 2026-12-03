module player_sprite (
    input  wire [10:0] pixel_x,
    input  wire [9:0]  pixel_y,

    input  wire [10:0] player_x,
    input  wire [9:0]  player_y,

    output reg         player_pixel
);

    wire [6:0] local_x;
    wire [5:0] local_y;

    assign local_x = pixel_x - player_x;
    assign local_y = pixel_y - player_y;

    always @(*) begin

        player_pixel = 1'b0;

        // Sprite okvir: 64 x 32
        if (
            pixel_x >= player_x &&
            pixel_x < player_x + 11'd64 &&
            pixel_y >= player_y &&
            pixel_y < player_y + 10'd32
        ) begin

            // Space-Invaders-like top / brod
            if (
                // cev topa
                ((local_x >= 29) && (local_x < 35) &&
                 (local_y >= 0)  && (local_y < 8)) ||

                // gornji deo
                ((local_x >= 22) && (local_x < 42) &&
                 (local_y >= 8)  && (local_y < 14)) ||

                // srednji deo
                ((local_x >= 14) && (local_x < 50) &&
                 (local_y >= 14) && (local_y < 20)) ||

                // glavno telo
                ((local_x >= 6)  && (local_x < 58) &&
                 (local_y >= 20) && (local_y < 27)) ||

                // donja baza
                ((local_x >= 0)  && (local_x < 64) &&
                 (local_y >= 27) && (local_y < 32))
            )
                player_pixel = 1'b1;

        end
    end

endmodule