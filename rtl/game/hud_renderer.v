module hud_renderer (
    input  wire [10:0] pixel_x,
    input  wire [9:0]  pixel_y,

    input  wire [1:0]  lives,
    input  wire [7:0]  score,

    output reg         hud_pixel
);

    reg [3:0] digit_hundreds;
    reg [3:0] digit_tens;
    reg [3:0] digit_ones;

    wire [7:0] score_div_100;
    wire [7:0] score_rem_100;
    wire [7:0] score_div_10;

    assign score_div_100 = score / 8'd100;
    assign score_rem_100 = score % 8'd100;
    assign score_div_10  = score_rem_100 / 8'd10;

    always @(*) begin

        digit_hundreds = score_div_100[3:0];
        digit_tens     = score_div_10[3:0];
        digit_ones     = (score_rem_100 % 8'd10);

    end

    // ------------------------------------------------
    // Funkcija za crtanje cifre 0-9
    // Cifra je 20 x 30 piksela
    // ------------------------------------------------
    function digit_pixel;

        input [3:0] digit;
        input [10:0] px;
        input [9:0]  py;
        input [10:0] x0;
        input [9:0]  y0;

        reg top_seg;
        reg mid_seg;
        reg bot_seg;

        reg upper_left;
        reg upper_right;
        reg lower_left;
        reg lower_right;

        begin

            top_seg =
                (px >= x0 + 11'd4) &&
                (px <  x0 + 11'd16) &&
                (py >= y0) &&
                (py <  y0 + 10'd4);

            mid_seg =
                (px >= x0 + 11'd4) &&
                (px <  x0 + 11'd16) &&
                (py >= y0 + 10'd13) &&
                (py <  y0 + 10'd17);

            bot_seg =
                (px >= x0 + 11'd4) &&
                (px <  x0 + 11'd16) &&
                (py >= y0 + 10'd26) &&
                (py <  y0 + 10'd30);

            upper_left =
                (px >= x0) &&
                (px <  x0 + 11'd4) &&
                (py >= y0 + 10'd4) &&
                (py <  y0 + 10'd13);

            upper_right =
                (px >= x0 + 11'd16) &&
                (px <  x0 + 11'd20) &&
                (py >= y0 + 10'd4) &&
                (py <  y0 + 10'd13);

            lower_left =
                (px >= x0) &&
                (px <  x0 + 11'd4) &&
                (py >= y0 + 10'd17) &&
                (py <  y0 + 10'd26);

            lower_right =
                (px >= x0 + 11'd16) &&
                (px <  x0 + 11'd20) &&
                (py >= y0 + 10'd17) &&
                (py <  y0 + 10'd26);

            case (digit)

                4'd0:
                    digit_pixel =
                        top_seg ||
                        bot_seg ||
                        upper_left ||
                        upper_right ||
                        lower_left ||
                        lower_right;

                4'd1:
                    digit_pixel =
                        upper_right ||
                        lower_right;

                4'd2:
                    digit_pixel =
                        top_seg ||
                        upper_right ||
                        mid_seg ||
                        lower_left ||
                        bot_seg;

                4'd3:
                    digit_pixel =
                        top_seg ||
                        upper_right ||
                        mid_seg ||
                        lower_right ||
                        bot_seg;

                4'd4:
                    digit_pixel =
                        upper_left ||
                        upper_right ||
                        mid_seg ||
                        lower_right;

                4'd5:
                    digit_pixel =
                        top_seg ||
                        upper_left ||
                        mid_seg ||
                        lower_right ||
                        bot_seg;

                4'd6:
                    digit_pixel =
                        top_seg ||
                        upper_left ||
                        mid_seg ||
                        lower_left ||
                        lower_right ||
                        bot_seg;

                4'd7:
                    digit_pixel =
                        top_seg ||
                        upper_right ||
                        lower_right;

                4'd8:
                    digit_pixel =
                        top_seg ||
                        mid_seg ||
                        bot_seg ||
                        upper_left ||
                        upper_right ||
                        lower_left ||
                        lower_right;

                4'd9:
                    digit_pixel =
                        top_seg ||
                        upper_left ||
                        upper_right ||
                        mid_seg ||
                        lower_right ||
                        bot_seg;

                default:
                    digit_pixel = 1'b0;

            endcase

        end

    endfunction

    // ------------------------------------------------
    // Glavni HUD
    // ------------------------------------------------
    always @(*) begin

        hud_pixel = 1'b0;

        // ------------------------------------------------
        // LIVES indikator
        //
        // Za sada jednostavno:
        // tri mala bela kvadrata predstavljaju zivote.
        // ------------------------------------------------

        if (lives >= 2'd1) begin

            if (
                pixel_x >= 11'd25 &&
                pixel_x <  11'd45 &&
                pixel_y >= 10'd20 &&
                pixel_y <  10'd35
            )
                hud_pixel = 1'b1;

        end

        if (lives >= 2'd2) begin

            if (
                pixel_x >= 11'd55 &&
                pixel_x <  11'd75 &&
                pixel_y >= 10'd20 &&
                pixel_y <  10'd35
            )
                hud_pixel = 1'b1;

        end

        if (lives >= 2'd3) begin

            if (
                pixel_x >= 11'd85 &&
                pixel_x <  11'd105 &&
                pixel_y >= 10'd20 &&
                pixel_y <  10'd35
            )
                hud_pixel = 1'b1;

        end

        // ------------------------------------------------
        // SCORE
        // desno gore
        // 3 cifre
        // ------------------------------------------------

        if (
            digit_pixel(
                digit_hundreds,
                pixel_x,
                pixel_y,
                11'd650,
                10'd15
            )
        )
            hud_pixel = 1'b1;

        if (
            digit_pixel(
                digit_tens,
                pixel_x,
                pixel_y,
                11'd680,
                10'd15
            )
        )
            hud_pixel = 1'b1;

        if (
            digit_pixel(
                digit_ones,
                pixel_x,
                pixel_y,
                11'd710,
                10'd15
            )
        )
            hud_pixel = 1'b1;

    end

endmodule