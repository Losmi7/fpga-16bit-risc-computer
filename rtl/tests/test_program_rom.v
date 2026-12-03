module test_program_rom (
    input  wire [9:0] SW,
    output wire [9:0] LEDG
);

    wire [15:0] rom_data;

    program_rom program_rom_inst (
        .address(SW[7:0]),
        .data(rom_data)
    );

    assign LEDG[7:0] = rom_data[7:0];
    assign LEDG[9:8] = 2'b00;

endmodule