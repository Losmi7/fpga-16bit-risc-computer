module program_rom (
    input  wire [7:0]  address,
    output wire [15:0] data
);

    reg [15:0] memory [0:255];

    // ------------------------------------------------
    // Program ROM
    //
    // Program se ucitava iz:
    // software/program.hex
    // ------------------------------------------------
    initial begin
        $readmemh("software/program.hex", memory);
    end

    assign data = memory[address];

endmodule