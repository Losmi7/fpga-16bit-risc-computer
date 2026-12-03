module register #(
    parameter WIDTH = 16
)(
    input  wire                 clk,
    input  wire                 reset_n,
    input  wire                 load,
    input  wire [WIDTH-1:0]     d,
    output reg  [WIDTH-1:0]     q
);

always @(posedge clk or negedge reset_n) begin
    if(!reset_n)
        q <= {WIDTH{1'b0}};
    else if(load)
        q <= d;
end

endmodule