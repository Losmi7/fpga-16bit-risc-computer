module computer_top (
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

    // ------------------------------------------------
    // Final FPGA computer system
    // ------------------------------------------------
    computer_system system_inst (
        .CLOCK_50(CLOCK_50),
        .BUTTON_0(BUTTON_0),
        .SW(SW),

        .PS2_KBCLK(PS2_KBCLK),
        .PS2_KBDAT(PS2_KBDAT),

        .LEDG(LEDG),

        .VGA_R(VGA_R),
        .VGA_G(VGA_G),
        .VGA_B(VGA_B),
        .VGA_HS(VGA_HS),
        .VGA_VS(VGA_VS)
    );

endmodule