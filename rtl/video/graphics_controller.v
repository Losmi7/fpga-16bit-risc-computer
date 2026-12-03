module graphics_controller (
    input  wire [10:0] pixel_x,
    input  wire [9:0]  pixel_y,
    input  wire        visible,

    input  wire [10:0] player_x,
    input  wire [9:0]  player_y,

    input  wire        bullet_active,
    input  wire [10:0] bullet_x,
    input  wire [9:0]  bullet_y,

    input  wire        enemy_bullet_active,
    input  wire [10:0] enemy_bullet_x,
    input  wire [9:0]  enemy_bullet_y,

    input  wire [10:0] enemy0_x,
    input  wire [10:0] enemy1_x,
    input  wire [10:0] enemy2_x,
    input  wire [10:0] enemy3_x,
    input  wire [10:0] enemy4_x,

    input  wire [9:0]  enemy_y,
    input  wire [14:0] enemy_alive,

    input  wire [1:0]  lives,
    input  wire [7:0]  score,

    input  wire        game_win,
    input  wire        game_over,

    output reg  [3:0] red,
    output reg  [3:0] green,
    output reg  [3:0] blue
);

    wire player_pixel;
    wire bullet_pixel;
    wire enemy_bullet_pixel;

    wire text_pixel;
    wire hud_pixel;

    wire enemy0_sprite_pixel;
    wire enemy1_sprite_pixel;
    wire enemy2_sprite_pixel;
    wire enemy3_sprite_pixel;
    wire enemy4_sprite_pixel;

    wire enemy5_sprite_pixel;
    wire enemy6_sprite_pixel;
    wire enemy7_sprite_pixel;
    wire enemy8_sprite_pixel;
    wire enemy9_sprite_pixel;

    wire enemy10_sprite_pixel;
    wire enemy11_sprite_pixel;
    wire enemy12_sprite_pixel;
    wire enemy13_sprite_pixel;
    wire enemy14_sprite_pixel;

    wire enemy0_pixel;
    wire enemy1_pixel;
    wire enemy2_pixel;
    wire enemy3_pixel;
    wire enemy4_pixel;

    wire enemy5_pixel;
    wire enemy6_pixel;
    wire enemy7_pixel;
    wire enemy8_pixel;
    wire enemy9_pixel;

    wire enemy10_pixel;
    wire enemy11_pixel;
    wire enemy12_pixel;
    wire enemy13_pixel;
    wire enemy14_pixel;

    // ------------------------------------------------
    // Igrac
    // ------------------------------------------------
    player_sprite player_sprite_inst (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),

        .player_x(player_x),
        .player_y(player_y),

        .player_pixel(player_pixel)
    );

    // ------------------------------------------------
    // WIN / GAME OVER tekst
    // ------------------------------------------------
    text_renderer text_renderer_inst (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),

        .show_win(game_win),
        .show_game_over(game_over),

        .text_pixel(text_pixel)
    );

    // ------------------------------------------------
    // HUD
    // ------------------------------------------------
    hud_renderer hud_renderer_inst (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),

        .lives(lives),
        .score(score),

        .hud_pixel(hud_pixel)
    );

    // ------------------------------------------------
    // Metak igraca
    // ------------------------------------------------
    assign bullet_pixel =
        bullet_active &&
        (pixel_x >= bullet_x) &&
        (pixel_x < bullet_x + 11'd4) &&
        (pixel_y >= bullet_y) &&
        (pixel_y < bullet_y + 10'd12);

    // ------------------------------------------------
    // Neprijateljski metak
    // ------------------------------------------------
    assign enemy_bullet_pixel =
        enemy_bullet_active &&
        (pixel_x >= enemy_bullet_x) &&
        (pixel_x < enemy_bullet_x + 11'd4) &&
        (pixel_y >= enemy_bullet_y) &&
        (pixel_y < enemy_bullet_y + 10'd12);

    // ================================================================
    // RED 0
    // ================================================================

    enemy_sprite enemy_sprite_0 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy0_x),
        .enemy_y(enemy_y),
        .enemy_pixel(enemy0_sprite_pixel)
    );

    enemy_sprite enemy_sprite_1 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy1_x),
        .enemy_y(enemy_y),
        .enemy_pixel(enemy1_sprite_pixel)
    );

    enemy_sprite enemy_sprite_2 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy2_x),
        .enemy_y(enemy_y),
        .enemy_pixel(enemy2_sprite_pixel)
    );

    enemy_sprite enemy_sprite_3 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy3_x),
        .enemy_y(enemy_y),
        .enemy_pixel(enemy3_sprite_pixel)
    );

    enemy_sprite enemy_sprite_4 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy4_x),
        .enemy_y(enemy_y),
        .enemy_pixel(enemy4_sprite_pixel)
    );

    assign enemy0_pixel = enemy_alive[0] && enemy0_sprite_pixel;
    assign enemy1_pixel = enemy_alive[1] && enemy1_sprite_pixel;
    assign enemy2_pixel = enemy_alive[2] && enemy2_sprite_pixel;
    assign enemy3_pixel = enemy_alive[3] && enemy3_sprite_pixel;
    assign enemy4_pixel = enemy_alive[4] && enemy4_sprite_pixel;

    // ================================================================
    // RED 1
    // ================================================================

    enemy_sprite enemy_sprite_5 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy0_x),
        .enemy_y(enemy_y + 10'd50),
        .enemy_pixel(enemy5_sprite_pixel)
    );

    enemy_sprite enemy_sprite_6 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy1_x),
        .enemy_y(enemy_y + 10'd50),
        .enemy_pixel(enemy6_sprite_pixel)
    );

    enemy_sprite enemy_sprite_7 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy2_x),
        .enemy_y(enemy_y + 10'd50),
        .enemy_pixel(enemy7_sprite_pixel)
    );

    enemy_sprite enemy_sprite_8 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy3_x),
        .enemy_y(enemy_y + 10'd50),
        .enemy_pixel(enemy8_sprite_pixel)
    );

    enemy_sprite enemy_sprite_9 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy4_x),
        .enemy_y(enemy_y + 10'd50),
        .enemy_pixel(enemy9_sprite_pixel)
    );

    assign enemy5_pixel = enemy_alive[5] && enemy5_sprite_pixel;
    assign enemy6_pixel = enemy_alive[6] && enemy6_sprite_pixel;
    assign enemy7_pixel = enemy_alive[7] && enemy7_sprite_pixel;
    assign enemy8_pixel = enemy_alive[8] && enemy8_sprite_pixel;
    assign enemy9_pixel = enemy_alive[9] && enemy9_sprite_pixel;

    // ================================================================
    // RED 2
    // ================================================================

    enemy_sprite enemy_sprite_10 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy0_x),
        .enemy_y(enemy_y + 10'd100),
        .enemy_pixel(enemy10_sprite_pixel)
    );

    enemy_sprite enemy_sprite_11 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy1_x),
        .enemy_y(enemy_y + 10'd100),
        .enemy_pixel(enemy11_sprite_pixel)
    );

    enemy_sprite enemy_sprite_12 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy2_x),
        .enemy_y(enemy_y + 10'd100),
        .enemy_pixel(enemy12_sprite_pixel)
    );

    enemy_sprite enemy_sprite_13 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy3_x),
        .enemy_y(enemy_y + 10'd100),
        .enemy_pixel(enemy13_sprite_pixel)
    );

    enemy_sprite enemy_sprite_14 (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .enemy_x(enemy4_x),
        .enemy_y(enemy_y + 10'd100),
        .enemy_pixel(enemy14_sprite_pixel)
    );

    assign enemy10_pixel = enemy_alive[10] && enemy10_sprite_pixel;
    assign enemy11_pixel = enemy_alive[11] && enemy11_sprite_pixel;
    assign enemy12_pixel = enemy_alive[12] && enemy12_sprite_pixel;
    assign enemy13_pixel = enemy_alive[13] && enemy13_sprite_pixel;
    assign enemy14_pixel = enemy_alive[14] && enemy14_sprite_pixel;

    // ------------------------------------------------
    // Iscrtavanje
    // ------------------------------------------------
    always @(*) begin

        // Default: crna pozadina
        red   = 4'h0;
        green = 4'h0;
        blue  = 4'h0;

        if (visible) begin

            // ------------------------------------------------
            // YOU WIN
            // ------------------------------------------------
            if (game_win) begin

                if (text_pixel) begin
                    red   = 4'h0;
                    green = 4'hF;
                    blue  = 4'h0;
                end

            end

            // ------------------------------------------------
            // GAME OVER
            // ------------------------------------------------
            else if (game_over) begin

                if (text_pixel) begin
                    red   = 4'hF;
                    green = 4'h0;
                    blue  = 4'h0;
                end

            end

            // ------------------------------------------------
            // NORMALNA IGRA
            // ------------------------------------------------
            else begin

                // HUD ima najveci prioritet
                if (hud_pixel) begin

                    red   = 4'hF;
                    green = 4'hF;
                    blue  = 4'hF;

                end

                // Igrac
                else if (player_pixel) begin

                    red   = 4'hF;
                    green = 4'hF;
                    blue  = 4'hF;

                end

                // Metak igraca
                else if (bullet_pixel) begin

                    red   = 4'hF;
                    green = 4'hF;
                    blue  = 4'hF;

                end

                // Neprijateljski metak
                else if (enemy_bullet_pixel) begin

                    red   = 4'hF;
                    green = 4'h0;
                    blue  = 4'h0;

                end

                // Neprijatelji
                else if (
                    enemy0_pixel  ||
                    enemy1_pixel  ||
                    enemy2_pixel  ||
                    enemy3_pixel  ||
                    enemy4_pixel  ||

                    enemy5_pixel  ||
                    enemy6_pixel  ||
                    enemy7_pixel  ||
                    enemy8_pixel  ||
                    enemy9_pixel  ||

                    enemy10_pixel ||
                    enemy11_pixel ||
                    enemy12_pixel ||
                    enemy13_pixel ||
                    enemy14_pixel
                ) begin

                    red   = 4'h0;
                    green = 4'hF;
                    blue  = 4'h0;

                end

            end

        end

    end

endmodule