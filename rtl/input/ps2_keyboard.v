module ps2_keyboard (
    input  wire       clk,
    input  wire       reset,
    input  wire       ps2_clk,
    input  wire       ps2_data,

    output reg  [7:0] scan_code,
    output reg        key_pressed,
    output reg        key_released
);

    // Sinhronizacija PS/2 clock-a
    reg [2:0] ps2_clk_sync;

    // PS/2 frame
    reg [10:0] shift_reg;
    reg [3:0]  bit_count;

    reg break_received;

    wire ps2_falling_edge;

    assign ps2_falling_edge =
        (ps2_clk_sync[2:1] == 2'b10);

    always @(posedge clk) begin

        // Sinhronizuj PS/2 clock sa CLOCK_50
        ps2_clk_sync <= {ps2_clk_sync[1:0], ps2_clk};

        // Default: impulsi traju jedan CLOCK_50 ciklus
        key_pressed  <= 1'b0;
        key_released <= 1'b0;

        if (reset) begin

            ps2_clk_sync   <= 3'b111;
            shift_reg      <= 11'd0;
            bit_count      <= 4'd0;

            scan_code      <= 8'd0;

            break_received <= 1'b0;

            key_pressed    <= 1'b0;
            key_released   <= 1'b0;

        end
        else if (ps2_falling_edge) begin

            // ------------------------------------------------
            // PS/2 frame:
            //
            // bit 0  = start
            // bit 1-8 = data
            // bit 9  = parity
            // bit 10 = stop
            // ------------------------------------------------

            shift_reg[bit_count] <= ps2_data;

            if (bit_count == 4'd10) begin

                bit_count <= 4'd0;

                // shift_reg[8:1] je primljeni scan code

                if (shift_reg[8:1] == 8'hF0) begin

                    // F0 znaci:
                    // sledeci kod je pusteni taster
                    break_received <= 1'b1;

                end
                else begin

                    scan_code <= shift_reg[8:1];

                    if (break_received) begin

                        // Taster je pusten
                        key_released   <= 1'b1;
                        break_received <= 1'b0;

                    end
                    else begin

                        // Taster je pritisnut
                        key_pressed <= 1'b1;

                    end
                end
            end
            else begin

                bit_count <= bit_count + 1'b1;

            end
        end
    end

endmodule