module reset_sync (
    input  wire clk,
    input  wire reset_button_n,
    output wire reset_n
);

    reg sync_1;
    reg sync_2;

    always @(posedge clk or negedge reset_button_n) begin
        if (!reset_button_n) begin
            sync_1 <= 1'b0;
            sync_2 <= 1'b0;
        end
        else begin
            sync_1 <= 1'b1;
            sync_2 <= sync_1;
        end
    end

    assign reset_n = sync_2;

endmodule