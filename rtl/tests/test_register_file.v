module test_register_file (
    input  wire       CLOCK_50,
    input  wire       BUTTON_0,
    input  wire [9:0] SW,
    output wire [9:0] LEDG
);

    wire [2:0] write_address;
    wire [2:0] read_address_a;
    wire [2:0] read_address_b;

    wire [15:0] write_data;
    wire [15:0] read_data_a;
    wire [15:0] read_data_b;

    assign write_address  = SW[2:0];
    assign read_address_a = SW[5:3];
    assign read_address_b = SW[8:6];

    // U testu upisujemo broj registra kao podatak.
    assign write_data = {13'd0, write_address};

    register_file register_file_inst (
        .clk(CLOCK_50),
        .reset_n(BUTTON_0),
        .write_enable(SW[9]),

        .read_address_a(read_address_a),
        .read_address_b(read_address_b),
        .write_address(write_address),

        .write_data(write_data),

        .read_data_a(read_data_a),
        .read_data_b(read_data_b)
    );

    assign LEDG[3:0] = read_data_a[3:0];
    assign LEDG[7:4] = read_data_b[3:0];
    assign LEDG[8]   = SW[9];
    assign LEDG[9]   = 1'b0;

endmodule