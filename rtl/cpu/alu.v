module alu #(
    parameter WIDTH = 16
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire [2:0]       operation,

    output reg  [WIDTH-1:0] result,
    output wire             zero,
    output reg              carry
);

    always @(*) begin
        result = {WIDTH{1'b0}};
        carry  = 1'b0;

        case (operation)
            3'b000: {carry, result} = {1'b0, a} + {1'b0, b};
            3'b001: result = a - b;
            3'b010: result = a & b;
            3'b011: result = a | b;
            3'b100: result = a ^ b;
            3'b101: result = ~a;
            3'b110: result = a << 1;
            3'b111: result = a >> 1;

            default: begin
                result = {WIDTH{1'b0}};
                carry  = 1'b0;
            end
        endcase
    end

    assign zero = (result == {WIDTH{1'b0}});

endmodule