module enemy_controller (
    input  wire        clk,
    input  wire        reset_n,
    input  wire        move_tick,

    input  wire        bullet_active,
    input  wire [10:0] bullet_x,
    input  wire [9:0]  bullet_y,

    output reg  [10:0] enemy0_x,
    output reg  [10:0] enemy1_x,
    output reg  [10:0] enemy2_x,
    output reg  [10:0] enemy3_x,
    output reg  [10:0] enemy4_x,

    output reg  [9:0]  enemy_y,

    output reg  [14:0] enemy_alive,
    output reg         hit
);

    reg direction_right;

    reg [10:0] leftmost_x;
    reg [10:0] rightmost_x;

    // ---------------------------------------------
    // Krajnja leva/desna ZIVA kolona
    // ---------------------------------------------
    always @(*) begin

        leftmost_x  = 11'd799;
        rightmost_x = 11'd0;

        // Kolona 0: enemy 0,5,10
        if (enemy_alive[0] || enemy_alive[5] || enemy_alive[10]) begin
            if (enemy0_x < leftmost_x)
                leftmost_x = enemy0_x;

            if (enemy0_x > rightmost_x)
                rightmost_x = enemy0_x;
        end

        // Kolona 1: enemy 1,6,11
        if (enemy_alive[1] || enemy_alive[6] || enemy_alive[11]) begin
            if (enemy1_x < leftmost_x)
                leftmost_x = enemy1_x;

            if (enemy1_x > rightmost_x)
                rightmost_x = enemy1_x;
        end

        // Kolona 2: enemy 2,7,12
        if (enemy_alive[2] || enemy_alive[7] || enemy_alive[12]) begin
            if (enemy2_x < leftmost_x)
                leftmost_x = enemy2_x;

            if (enemy2_x > rightmost_x)
                rightmost_x = enemy2_x;
        end

        // Kolona 3: enemy 3,8,13
        if (enemy_alive[3] || enemy_alive[8] || enemy_alive[13]) begin
            if (enemy3_x < leftmost_x)
                leftmost_x = enemy3_x;

            if (enemy3_x > rightmost_x)
                rightmost_x = enemy3_x;
        end

        // Kolona 4: enemy 4,9,14
        if (enemy_alive[4] || enemy_alive[9] || enemy_alive[14]) begin
            if (enemy4_x < leftmost_x)
                leftmost_x = enemy4_x;

            if (enemy4_x > rightmost_x)
                rightmost_x = enemy4_x;
        end
    end

    // ---------------------------------------------
    // Collision funkcija
    // ---------------------------------------------
    function bullet_hits;
        input [10:0] ex;
        input [9:0]  ey;

        begin
            bullet_hits =
                (bullet_x + 11'd4 > ex) &&
                (bullet_x < ex + 11'd40) &&
                (bullet_y + 10'd12 > ey) &&
                (bullet_y < ey + 10'd24);
        end
    endfunction

    // ---------------------------------------------
    // Glavna logika
    // ---------------------------------------------
    always @(posedge clk or negedge reset_n) begin

        if (!reset_n) begin

            enemy0_x <= 11'd180;
            enemy1_x <= 11'd260;
            enemy2_x <= 11'd340;
            enemy3_x <= 11'd420;
            enemy4_x <= 11'd500;

            enemy_y <= 10'd80;

            enemy_alive <= 15'b111111111111111;

            direction_right <= 1'b1;

            hit <= 1'b0;

        end
        else begin

            hit <= 1'b0;

            // -------------------------------------
            // Collision detection
            // Red 0
            // -------------------------------------
            if (bullet_active) begin

                if (enemy_alive[0] &&
                    bullet_hits(enemy0_x, enemy_y)) begin
                    enemy_alive[0] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[1] &&
                         bullet_hits(enemy1_x, enemy_y)) begin
                    enemy_alive[1] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[2] &&
                         bullet_hits(enemy2_x, enemy_y)) begin
                    enemy_alive[2] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[3] &&
                         bullet_hits(enemy3_x, enemy_y)) begin
                    enemy_alive[3] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[4] &&
                         bullet_hits(enemy4_x, enemy_y)) begin
                    enemy_alive[4] <= 1'b0;
                    hit <= 1'b1;
                end

                // ---------------------------------
                // Red 1: y + 50
                // ---------------------------------
                else if (enemy_alive[5] &&
                         bullet_hits(enemy0_x, enemy_y + 10'd50)) begin
                    enemy_alive[5] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[6] &&
                         bullet_hits(enemy1_x, enemy_y + 10'd50)) begin
                    enemy_alive[6] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[7] &&
                         bullet_hits(enemy2_x, enemy_y + 10'd50)) begin
                    enemy_alive[7] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[8] &&
                         bullet_hits(enemy3_x, enemy_y + 10'd50)) begin
                    enemy_alive[8] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[9] &&
                         bullet_hits(enemy4_x, enemy_y + 10'd50)) begin
                    enemy_alive[9] <= 1'b0;
                    hit <= 1'b1;
                end

                // ---------------------------------
                // Red 2: y + 100
                // ---------------------------------
                else if (enemy_alive[10] &&
                         bullet_hits(enemy0_x, enemy_y + 10'd100)) begin
                    enemy_alive[10] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[11] &&
                         bullet_hits(enemy1_x, enemy_y + 10'd100)) begin
                    enemy_alive[11] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[12] &&
                         bullet_hits(enemy2_x, enemy_y + 10'd100)) begin
                    enemy_alive[12] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[13] &&
                         bullet_hits(enemy3_x, enemy_y + 10'd100)) begin
                    enemy_alive[13] <= 1'b0;
                    hit <= 1'b1;
                end

                else if (enemy_alive[14] &&
                         bullet_hits(enemy4_x, enemy_y + 10'd100)) begin
                    enemy_alive[14] <= 1'b0;
                    hit <= 1'b1;
                end
            end

            // -------------------------------------
            // Kretanje formacije
            // -------------------------------------
            if (move_tick &&
                enemy_alive != 15'b000000000000000) begin

                if (direction_right) begin

                    if (rightmost_x + 11'd40 >= 11'd790) begin

                        direction_right <= 1'b0;
                        enemy_y <= enemy_y + 10'd20;

                    end
                    else begin

                        enemy0_x <= enemy0_x + 11'd2;
                        enemy1_x <= enemy1_x + 11'd2;
                        enemy2_x <= enemy2_x + 11'd2;
                        enemy3_x <= enemy3_x + 11'd2;
                        enemy4_x <= enemy4_x + 11'd2;

                    end

                end
                else begin

                    if (leftmost_x <= 11'd10) begin

                        direction_right <= 1'b1;
                        enemy_y <= enemy_y + 10'd20;

                    end
                    else begin

                        enemy0_x <= enemy0_x - 11'd2;
                        enemy1_x <= enemy1_x - 11'd2;
                        enemy2_x <= enemy2_x - 11'd2;
                        enemy3_x <= enemy3_x - 11'd2;
                        enemy4_x <= enemy4_x - 11'd2;

                    end
                end
            end
        end
    end

endmodule