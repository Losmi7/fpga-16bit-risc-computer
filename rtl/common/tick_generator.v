module tick_generator #(
    parameter COUNT_MAX = 25_000_000
)(
    input  wire clk,
    input  wire reset_n,
    output reg  tick
);

    reg [31:0] counter;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            counter <= 32'd0;
            tick    <= 1'b0;
        end
        else begin
            if (counter == COUNT_MAX - 1) begin
                counter <= 32'd0;
                tick    <= 1'b1;
            end
            else begin
                counter <= counter + 1'b1;
                tick    <= 1'b0;
            end
        end
    end

endmodule