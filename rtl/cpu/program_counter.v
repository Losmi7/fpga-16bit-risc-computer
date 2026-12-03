module program_counter #(
    parameter WIDTH = 16
)(
    input  wire                 clk,
    input  wire                 reset_n,
    input  wire                 enable,
    input  wire                 load,
    input  wire [WIDTH-1:0]     next_pc,

    output reg [WIDTH-1:0]      pc
);

always @(posedge clk or negedge reset_n) begin

    if(!reset_n)
        pc <= 0;

    else if(load)
        pc <= next_pc;

    else if(enable)
        pc <= pc + 1'b1;

end

endmodule