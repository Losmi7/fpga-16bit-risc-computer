module register_file (
    input  wire        clk,
    input  wire        reset_n,
    input  wire        write_enable,

    input  wire [2:0]  read_address_a,
    input  wire [2:0]  read_address_b,
    input  wire [2:0]  write_address,
    input  wire [15:0] write_data,

    input  wire [2:0]  debug_address,

    output wire [15:0] read_data_a,
    output wire [15:0] read_data_b,
    output wire [15:0] debug_data
);

    reg [15:0] registers [0:7];

    integer i;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            for (i = 0; i < 8; i = i + 1)
                registers[i] <= 16'd0;
        end
        else if (write_enable && write_address != 3'd0) begin
            registers[write_address] <= write_data;
        end
    end

    assign read_data_a =
        (read_address_a == 3'd0) ? 16'd0 :
        registers[read_address_a];

    assign read_data_b =
        (read_address_b == 3'd0) ? 16'd0 :
        registers[read_address_b];

    assign debug_data =
        (debug_address == 3'd0) ? 16'd0 :
        registers[debug_address];

endmodule