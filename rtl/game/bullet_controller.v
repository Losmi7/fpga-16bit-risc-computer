module bullet_controller (
    input  wire        clk,
    input  wire        reset_n,

    input  wire        shoot,
    input  wire        move_tick,

    input  wire        hit,

    input  wire [10:0] player_x,
    input  wire [9:0]  player_y,

    output reg         bullet_active,
    output reg  [10:0] bullet_x,
    output reg  [9:0]  bullet_y
);

    always @(posedge clk or negedge reset_n) begin

        if (!reset_n) begin

            bullet_active <= 1'b0;
            bullet_x      <= 11'd0;
            bullet_y      <= 10'd0;

        end
        else begin

            // Pogodak -> metak nestaje
            if (hit) begin

                bullet_active <= 1'b0;

            end

            // Ispaljivanje novog metka
            else if (shoot && !bullet_active) begin

                bullet_active <= 1'b1;

                bullet_x <= player_x + 11'd30;

                if (player_y >= 10'd10)
                    bullet_y <= player_y - 10'd10;
                else
                    bullet_y <= 10'd0;

            end

            // Kretanje metka nagore
            else if (bullet_active && move_tick) begin

                if (bullet_y >= 10'd6) begin

                    bullet_y <= bullet_y - 10'd6;

                end
                else begin

                    bullet_active <= 1'b0;
                    bullet_y      <= 10'd0;

                end
            end
        end
    end

endmodule