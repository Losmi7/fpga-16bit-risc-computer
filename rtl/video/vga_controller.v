module vga_controller (
    input  wire        pixel_clk,
    input  wire        reset_n,

    output reg  [10:0] pixel_x,
    output reg  [9:0]  pixel_y,
    output wire        visible,

    output wire        hsync,
    output wire        vsync
);

    // 800x600 @ 60 Hz
    // Pixel clock = 40 MHz
    //
    // Horizontal:
    // active      = 800
    // front porch = 40
    // sync        = 128
    // back porch  = 88
    // total       = 1056
    //
    // Vertical:
    // active      = 600
    // front porch = 1
    // sync        = 4
    // back porch  = 23
    // total       = 628

    always @(posedge pixel_clk or negedge reset_n) begin
        if (!reset_n) begin
            pixel_x <= 11'd0;
            pixel_y <= 10'd0;
        end
        else begin
            if (pixel_x == 11'd1055) begin
                pixel_x <= 11'd0;

                if (pixel_y == 10'd627)
                    pixel_y <= 10'd0;
                else
                    pixel_y <= pixel_y + 10'd1;
            end
            else begin
                pixel_x <= pixel_x + 11'd1;
            end
        end
    end

    assign visible =
        (pixel_x < 11'd800) &&
        (pixel_y < 10'd600);

    // 800x600 @ 60 Hz koristi pozitivne sync pulseve
    assign hsync =
        (pixel_x >= 11'd840) &&
        (pixel_x <  11'd968);

    assign vsync =
        (pixel_y >= 10'd601) &&
        (pixel_y <  10'd605);

endmodule