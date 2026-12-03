module instruction_register (
    input  wire        clk,
    input  wire        reset_n,
    input  wire        load,
    input  wire [15:0] instruction_in,
    output wire [15:0] instruction_out
);

    register #(
        .WIDTH(16)
    ) instruction_register_inst (
        .clk(clk),
        .reset_n(reset_n),
        .load(load),
        .d(instruction_in),
        .q(instruction_out)
    );

endmodule