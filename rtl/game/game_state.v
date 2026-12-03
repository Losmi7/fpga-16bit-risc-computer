module game_state (
    input  wire        clk,
    input  wire        reset_n,

    input  wire [14:0] enemy_alive,
    input  wire [9:0]  enemy_y,

    input  wire        player_hit,

    output reg  [1:0]  lives,

    output reg         game_win,
    output reg         game_over,
    output wire        game_running
);

    reg [9:0] lowest_enemy_bottom;

    assign game_running =
        !game_win &&
        !game_over;

    // ------------------------------------------------
    // Najnizi ZIVI red
    // ------------------------------------------------
    always @(*) begin

        lowest_enemy_bottom =
            enemy_y + 10'd24;

        if (enemy_alive[14:10] != 5'b00000) begin

            lowest_enemy_bottom =
                enemy_y + 10'd124;

        end
        else if (enemy_alive[9:5] != 5'b00000) begin

            lowest_enemy_bottom =
                enemy_y + 10'd74;

        end
        else if (enemy_alive[4:0] != 5'b00000) begin

            lowest_enemy_bottom =
                enemy_y + 10'd24;

        end

    end

    // ------------------------------------------------
    // Stanje igre
    // ------------------------------------------------
    always @(posedge clk or negedge reset_n) begin

        if (!reset_n) begin

            lives     <= 2'd3;

            game_win  <= 1'b0;
            game_over <= 1'b0;

        end
        else begin

            // ----------------------------------------
            // Pogodak igraca
            // ----------------------------------------
            if (player_hit && game_running) begin

                if (lives > 2'd1) begin

                    lives <= lives - 2'd1;

                end
                else begin

                    lives     <= 2'd0;
                    game_over <= 1'b1;

                end

            end

            // ----------------------------------------
            // Pobeda
            // ----------------------------------------
            if (enemy_alive == 15'b000000000000000) begin

                game_win <= 1'b1;

            end

            // ----------------------------------------
            // Neprijatelji stigli do igraca
            // ----------------------------------------
            else if (lowest_enemy_bottom >= 10'd440) begin

                game_over <= 1'b1;

            end

        end

    end

endmodule