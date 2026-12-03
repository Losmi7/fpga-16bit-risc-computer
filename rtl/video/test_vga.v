module test_vga (
    input  wire       CLOCK_50,
    input  wire       BUTTON_0,
    input  wire [1:0] SW,

    input  wire       PS2_KBCLK,
    input  wire       PS2_KBDAT,

    output wire [9:0] LEDG,

    output wire [3:0] VGA_R,
    output wire [3:0] VGA_G,
    output wire [3:0] VGA_B,
    output wire       VGA_HS,
    output wire       VGA_VS
);

    wire pixel_clk;
    wire pll_locked;
    wire vga_reset_n;

    wire [10:0] pixel_x;
    wire [9:0]  pixel_y;
    wire        visible;

    wire [3:0] red;
    wire [3:0] green;
    wire [3:0] blue;

    wire move_tick;

    // ------------------------------------------------
    // PS/2
    // ------------------------------------------------
    wire [7:0] scan_code;
    wire       key_pressed;
    wire       key_released;

    reg move_left;
    reg move_right;
    reg shoot_key_down;

    // ------------------------------------------------
    // Player
    // ------------------------------------------------
    reg [10:0] player_x;
    reg [9:0]  player_y;

    // ------------------------------------------------
    // Player bullet
    // ------------------------------------------------
    wire        bullet_active;
    wire [10:0] bullet_x;
    wire [9:0]  bullet_y;

    // ------------------------------------------------
    // Enemies
    // ------------------------------------------------
    wire [10:0] enemy0_x;
    wire [10:0] enemy1_x;
    wire [10:0] enemy2_x;
    wire [10:0] enemy3_x;
    wire [10:0] enemy4_x;

    wire [9:0]  enemy_y;
    wire [14:0] enemy_alive;

    wire hit;

    // ------------------------------------------------
    // Enemy bullet
    // ------------------------------------------------
    wire        enemy_bullet_active;
    wire [10:0] enemy_bullet_x;
    wire [9:0]  enemy_bullet_y;

    wire player_hit;

    // ------------------------------------------------
    // Game state
    // ------------------------------------------------
    wire [1:0] lives;

    wire game_win;
    wire game_over;
    wire game_running;

    // ------------------------------------------------
    // Score
    // ------------------------------------------------
    wire [7:0] score;

    // ------------------------------------------------
    // CPU bus
    // ------------------------------------------------
    wire [7:0]  cpu_bus_address;
    wire [15:0] cpu_bus_write_data;
    wire        cpu_bus_write_enable;
    wire [15:0] cpu_bus_read_data;

    wire [15:0] cpu_debug_register_data;
    wire [15:0] cpu_debug_pc;
    wire [15:0] cpu_debug_instruction;
    wire        cpu_debug_zero_flag;
    wire        cpu_halted;

    // ------------------------------------------------
    // Memory-mapped peripherals
    // ------------------------------------------------
    wire [15:0] keyboard_status;
    wire [15:0] score_status;
    wire [15:0] lives_status;
    wire [15:0] game_status;

    wire [15:0] cpu_output;

    // ------------------------------------------------
    // CPU-generated commands
    //
    // F4h:
    // bit 0 = LEFT
    // bit 1 = RIGHT
    // bit 2 = SHOOT
    // ------------------------------------------------
    wire cpu_move_left;
    wire cpu_move_right;
    wire cpu_shoot_level;

    assign cpu_move_left  = cpu_output[0];
    assign cpu_move_right = cpu_output[1];
    assign cpu_shoot_level = cpu_output[2];

    // ------------------------------------------------
    // SHOOT edge detector
    //
    // CPU prosledjuje stanje Space tastera.
    // Ovde od 0 -> 1 pravimo samo jedan shoot impuls.
    // ------------------------------------------------
    reg cpu_shoot_previous;

    wire cpu_shoot_pulse;

    assign cpu_shoot_pulse =
        cpu_shoot_level && !cpu_shoot_previous;

    always @(posedge CLOCK_50 or negedge BUTTON_0) begin

        if (!BUTTON_0)
            cpu_shoot_previous <= 1'b0;
        else
            cpu_shoot_previous <= cpu_shoot_level;

    end

    // ------------------------------------------------
    // F0h - keyboard input
    //
    // bit 0 = A
    // bit 1 = D
    // bit 2 = SPACE
    //
    // Sada je i SPACE stabilno stanje tastera,
    // a ne kratki PS/2 impuls.
    // ------------------------------------------------
    assign keyboard_status = {
        13'd0,
        shoot_key_down,
        move_right,
        move_left
    };

    // ------------------------------------------------
    // F1h - score
    // ------------------------------------------------
    assign score_status = {
        8'd0,
        score
    };

    // ------------------------------------------------
    // F2h - lives
    // ------------------------------------------------
    assign lives_status = {
        14'd0,
        lives
    };

    // ------------------------------------------------
    // F3h - game status
    //
    // bit 0 = running
    // bit 1 = win
    // bit 2 = game over
    // ------------------------------------------------
    assign game_status = {
        13'd0,
        game_over,
        game_win,
        game_running
    };

    // ------------------------------------------------
    // CPU
    // ------------------------------------------------
    cpu cpu_inst (
        .clk(CLOCK_50),
        .reset_n(BUTTON_0),

        .bus_address(cpu_bus_address),
        .bus_write_data(cpu_bus_write_data),
        .bus_write_enable(cpu_bus_write_enable),
        .bus_read_data(cpu_bus_read_data),

        .debug_register_address(3'b010),

        .debug_register_data(cpu_debug_register_data),
        .debug_pc(cpu_debug_pc),
        .debug_instruction(cpu_debug_instruction),
        .debug_zero_flag(cpu_debug_zero_flag),
        .halted(cpu_halted)
    );

    // ------------------------------------------------
    // RAM + Memory-mapped I/O
    // ------------------------------------------------
    io_controller io_controller_inst (
        .clk(CLOCK_50),
        .reset_n(BUTTON_0),

        .address(cpu_bus_address),
        .write_data(cpu_bus_write_data),
        .write_enable(cpu_bus_write_enable),

        .keyboard_status(keyboard_status),
        .score(score_status),
        .lives(lives_status),
        .game_status(game_status),

        .read_data(cpu_bus_read_data),

        .cpu_output(cpu_output)
    );

    // ------------------------------------------------
    // PS/2 keyboard
    // ------------------------------------------------
    ps2_keyboard ps2_keyboard_inst (
        .clk(CLOCK_50),
        .reset(~BUTTON_0),

        .ps2_clk(PS2_KBCLK),
        .ps2_data(PS2_KBDAT),

        .scan_code(scan_code),
        .key_pressed(key_pressed),
        .key_released(key_released)
    );

    // ------------------------------------------------
    // LED DEBUG
    //
    // LEDG0 = CPU LEFT
    // LEDG1 = CPU RIGHT
    // LEDG2 = CPU SHOOT level
    //
    // LEDG8 = CPU halted
    // LEDG9 = CPU control indicator
    // ------------------------------------------------
    assign LEDG[7:0] = cpu_output[7:0];

    assign LEDG[8] = cpu_halted;
    assign LEDG[9] = 1'b1;

    // ------------------------------------------------
    // Keyboard state registers
    //
    // A     = 1Ch
    // D     = 23h
    // SPACE = 29h
    // ------------------------------------------------
    always @(posedge CLOCK_50 or negedge BUTTON_0) begin

        if (!BUTTON_0) begin

            move_left      <= 1'b0;
            move_right     <= 1'b0;
            shoot_key_down <= 1'b0;

        end
        else begin

            if (key_pressed) begin

                if (scan_code == 8'h1C)
                    move_left <= 1'b1;

                if (scan_code == 8'h23)
                    move_right <= 1'b1;

                if (scan_code == 8'h29)
                    shoot_key_down <= 1'b1;

            end

            if (key_released) begin

                if (scan_code == 8'h1C)
                    move_left <= 1'b0;

                if (scan_code == 8'h23)
                    move_right <= 1'b0;

                if (scan_code == 8'h29)
                    shoot_key_down <= 1'b0;

            end

        end

    end

    // ------------------------------------------------
    // PLL
    // ------------------------------------------------
    vga_pll vga_pll_inst (
        .inclk0(CLOCK_50),
        .areset(~BUTTON_0),

        .c0(pixel_clk),
        .locked(pll_locked)
    );

    assign vga_reset_n =
        BUTTON_0 & pll_locked;

    // ------------------------------------------------
    // VGA controller
    // ------------------------------------------------
    vga_controller vga_controller_inst (
        .pixel_clk(pixel_clk),
        .reset_n(vga_reset_n),

        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .visible(visible),

        .hsync(VGA_HS),
        .vsync(VGA_VS)
    );

    // ------------------------------------------------
    // Movement tick
    // ------------------------------------------------
    tick_generator #(
        .COUNT_MAX(1_000_000)
    ) move_tick_generator (
        .clk(CLOCK_50),
        .reset_n(BUTTON_0),

        .tick(move_tick)
    );

    // ------------------------------------------------
    // PLAYER MOVEMENT
    //
    // Sada samo CPU izlazi upravljaju igracem.
    // ------------------------------------------------
    always @(posedge CLOCK_50 or negedge BUTTON_0) begin

        if (!BUTTON_0) begin

            player_x <= 11'd300;
            player_y <= 10'd450;

        end

        else if (move_tick && game_running) begin

            if (cpu_move_left && !cpu_move_right) begin

                if (player_x >= 11'd4)
                    player_x <= player_x - 11'd4;
                else
                    player_x <= 11'd0;

            end

            else if (cpu_move_right && !cpu_move_left) begin

                if (player_x <= 11'd732)
                    player_x <= player_x + 11'd4;
                else
                    player_x <= 11'd736;

            end

        end

    end

    // ------------------------------------------------
    // Player bullet
    //
    // KLJUCNA PROMENA:
    //
    // Pre:
    // PS/2 -> shoot
    //
    // Sada:
    // PS/2 -> F0h -> CPU -> F4h ->
    // rising edge -> cpu_shoot_pulse -> bullet
    // ------------------------------------------------
    bullet_controller bullet_controller_inst (
        .clk(CLOCK_50),
        .reset_n(BUTTON_0),

        .shoot(cpu_shoot_pulse && game_running),
        .move_tick(move_tick),

        .hit(hit),

        .player_x(player_x),
        .player_y(player_y),

        .bullet_active(bullet_active),
        .bullet_x(bullet_x),
        .bullet_y(bullet_y)
    );

    // ------------------------------------------------
    // Enemies
    // ------------------------------------------------
    enemy_controller enemy_controller_inst (
        .clk(CLOCK_50),
        .reset_n(BUTTON_0),

        .move_tick(move_tick && game_running),

        .bullet_active(bullet_active && game_running),
        .bullet_x(bullet_x),
        .bullet_y(bullet_y),

        .enemy0_x(enemy0_x),
        .enemy1_x(enemy1_x),
        .enemy2_x(enemy2_x),
        .enemy3_x(enemy3_x),
        .enemy4_x(enemy4_x),

        .enemy_y(enemy_y),
        .enemy_alive(enemy_alive),

        .hit(hit)
    );

    // ------------------------------------------------
    // Enemy bullet
    // ------------------------------------------------
    enemy_bullet_controller enemy_bullet_controller_inst (
        .clk(CLOCK_50),
        .reset_n(BUTTON_0),

        .move_tick(move_tick && game_running),

        .enemy_alive(enemy_alive),

        .enemy0_x(enemy0_x),
        .enemy1_x(enemy1_x),
        .enemy2_x(enemy2_x),
        .enemy3_x(enemy3_x),
        .enemy4_x(enemy4_x),

        .enemy_y(enemy_y),

        .player_x(player_x),
        .player_y(player_y),

        .enemy_bullet_active(enemy_bullet_active),
        .enemy_bullet_x(enemy_bullet_x),
        .enemy_bullet_y(enemy_bullet_y),

        .player_hit(player_hit)
    );

    // ------------------------------------------------
    // Score
    // ------------------------------------------------
    score_controller score_controller_inst (
        .clk(CLOCK_50),
        .reset_n(BUTTON_0),

        .hit(hit),

        .score(score)
    );

    // ------------------------------------------------
    // Game state
    // ------------------------------------------------
    game_state game_state_inst (
        .clk(CLOCK_50),
        .reset_n(BUTTON_0),

        .enemy_alive(enemy_alive),
        .enemy_y(enemy_y),

        .player_hit(player_hit),

        .lives(lives),

        .game_win(game_win),
        .game_over(game_over),
        .game_running(game_running)
    );

    // ------------------------------------------------
    // Graphics
    // ------------------------------------------------
    graphics_controller graphics_controller_inst (
        .pixel_x(pixel_x),
        .pixel_y(pixel_y),
        .visible(visible),

        .player_x(player_x),
        .player_y(player_y),

        .bullet_active(bullet_active),
        .bullet_x(bullet_x),
        .bullet_y(bullet_y),

        .enemy_bullet_active(enemy_bullet_active),
        .enemy_bullet_x(enemy_bullet_x),
        .enemy_bullet_y(enemy_bullet_y),

        .enemy0_x(enemy0_x),
        .enemy1_x(enemy1_x),
        .enemy2_x(enemy2_x),
        .enemy3_x(enemy3_x),
        .enemy4_x(enemy4_x),

        .enemy_y(enemy_y),
        .enemy_alive(enemy_alive),

        .lives(lives),
        .score(score),

        .game_win(game_win),
        .game_over(game_over),

        .red(red),
        .green(green),
        .blue(blue)
    );

    // ------------------------------------------------
    // VGA outputs
    // ------------------------------------------------
    assign VGA_R = red;
    assign VGA_G = green;
    assign VGA_B = blue;

endmodule