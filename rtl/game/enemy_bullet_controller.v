module enemy_bullet_controller (
    input  wire        clk,
    input  wire        reset_n,
    input  wire        move_tick,

    input  wire [14:0] enemy_alive,

    input  wire [10:0] enemy0_x,
    input  wire [10:0] enemy1_x,
    input  wire [10:0] enemy2_x,
    input  wire [10:0] enemy3_x,
    input  wire [10:0] enemy4_x,

    input  wire [9:0]  enemy_y,

    input  wire [10:0] player_x,
    input  wire [9:0]  player_y,

    output reg         enemy_bullet_active,
    output reg  [10:0] enemy_bullet_x,
    output reg  [9:0]  enemy_bullet_y,

    output reg         player_hit
);

    reg [7:0] shoot_counter;
    reg [2:0] selected_column;

    function [9:0] get_enemy_y;
        input [2:0] column;

        begin
            case (column)

                3'd0: begin
                    if (enemy_alive[10])
                        get_enemy_y = enemy_y + 10'd100;
                    else if (enemy_alive[5])
                        get_enemy_y = enemy_y + 10'd50;
                    else
                        get_enemy_y = enemy_y;
                end

                3'd1: begin
                    if (enemy_alive[11])
                        get_enemy_y = enemy_y + 10'd100;
                    else if (enemy_alive[6])
                        get_enemy_y = enemy_y + 10'd50;
                    else
                        get_enemy_y = enemy_y;
                end

                3'd2: begin
                    if (enemy_alive[12])
                        get_enemy_y = enemy_y + 10'd100;
                    else if (enemy_alive[7])
                        get_enemy_y = enemy_y + 10'd50;
                    else
                        get_enemy_y = enemy_y;
                end

                3'd3: begin
                    if (enemy_alive[13])
                        get_enemy_y = enemy_y + 10'd100;
                    else if (enemy_alive[8])
                        get_enemy_y = enemy_y + 10'd50;
                    else
                        get_enemy_y = enemy_y;
                end

                default: begin
                    if (enemy_alive[14])
                        get_enemy_y = enemy_y + 10'd100;
                    else if (enemy_alive[9])
                        get_enemy_y = enemy_y + 10'd50;
                    else
                        get_enemy_y = enemy_y;
                end

            endcase
        end
    endfunction

    function column_alive;
        input [2:0] column;

        begin
            case (column)

                3'd0:
                    column_alive =
                        enemy_alive[0] ||
                        enemy_alive[5] ||
                        enemy_alive[10];

                3'd1:
                    column_alive =
                        enemy_alive[1] ||
                        enemy_alive[6] ||
                        enemy_alive[11];

                3'd2:
                    column_alive =
                        enemy_alive[2] ||
                        enemy_alive[7] ||
                        enemy_alive[12];

                3'd3:
                    column_alive =
                        enemy_alive[3] ||
                        enemy_alive[8] ||
                        enemy_alive[13];

                default:
                    column_alive =
                        enemy_alive[4] ||
                        enemy_alive[9] ||
                        enemy_alive[14];

            endcase
        end
    endfunction

    always @(posedge clk or negedge reset_n) begin

        if (!reset_n) begin

            enemy_bullet_active <= 1'b0;
            enemy_bullet_x      <= 11'd0;
            enemy_bullet_y      <= 10'd0;

            shoot_counter       <= 8'd0;
            selected_column     <= 3'd0;

            player_hit          <= 1'b0;

        end
        else begin

            player_hit <= 1'b0;

            if (move_tick) begin

                // ------------------------------------------------
                // Postojeci metak
                // ------------------------------------------------
                if (enemy_bullet_active) begin

                    // Sudar sa igracem
                    if (
                        (enemy_bullet_x + 11'd4 > player_x) &&
                        (enemy_bullet_x < player_x + 11'd64) &&
                        (enemy_bullet_y + 10'd12 > player_y) &&
                        (enemy_bullet_y < player_y + 10'd32)
                    ) begin

                        enemy_bullet_active <= 1'b0;
                        player_hit          <= 1'b1;

                    end

                    // Pomeranje metka nadole
                    else if (enemy_bullet_y < 10'd590) begin

                        enemy_bullet_y <=
                            enemy_bullet_y + 10'd5;

                    end

                    // Metak izasao sa ekrana
                    else begin

                        enemy_bullet_active <= 1'b0;

                    end

                end

                // ------------------------------------------------
                // Nema aktivnog metka
                // ------------------------------------------------
                else begin

                    if (shoot_counter >= 8'd100) begin

                        shoot_counter <= 8'd0;

                        if (column_alive(selected_column)) begin

                            enemy_bullet_active <= 1'b1;

                            case (selected_column)

                                3'd0:
                                    enemy_bullet_x <=
                                        enemy0_x + 11'd18;

                                3'd1:
                                    enemy_bullet_x <=
                                        enemy1_x + 11'd18;

                                3'd2:
                                    enemy_bullet_x <=
                                        enemy2_x + 11'd18;

                                3'd3:
                                    enemy_bullet_x <=
                                        enemy3_x + 11'd18;

                                default:
                                    enemy_bullet_x <=
                                        enemy4_x + 11'd18;

                            endcase

                            enemy_bullet_y <=
                                get_enemy_y(selected_column)
                                + 10'd24;

                        end

                        if (selected_column >= 3'd4)
                            selected_column <= 3'd0;
                        else
                            selected_column <=
                                selected_column + 3'd1;

                    end
                    else begin

                        shoot_counter <=
                            shoot_counter + 8'd1;

                    end

                end

            end

        end

    end

endmodule