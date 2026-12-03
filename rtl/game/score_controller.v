module score_controller (
    input  wire       clk,
    input  wire       reset_n,
    input  wire       hit,

    output reg [7:0]  score
);

    // ------------------------------------------------
    // SCORE
    //
    // Svaki unisteni neprijatelj = 10 poena
    //
    // 15 neprijatelja:
    // maksimalni score = 150
    // ------------------------------------------------

    always @(posedge clk or negedge reset_n) begin

        if (!reset_n) begin

            score <= 8'd0;

        end
        else begin

            if (hit) begin

                score <= score + 8'd10;

            end

        end

    end

endmodule