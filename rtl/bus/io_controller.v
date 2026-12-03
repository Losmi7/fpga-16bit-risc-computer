module io_controller (
    input  wire        clk,
    input  wire        reset_n,

    input  wire [7:0]  address,
    input  wire [15:0] write_data,
    input  wire        write_enable,

    // Ulazne periferije
    input  wire [15:0] keyboard_status,
    input  wire [15:0] score,
    input  wire [15:0] lives,
    input  wire [15:0] game_status,

    // CPU read data
    output reg  [15:0] read_data,

    // CPU-controlled output peripheral
    output reg  [15:0] cpu_output
);

    // ------------------------------------------------
    // RAM
    // ------------------------------------------------
    wire [15:0] ram_read_data;
    wire        ram_write_enable;

    // 00h-EFh = RAM
    // F0h-FFh = I/O prostor
    assign ram_write_enable =
        write_enable && (address < 8'hF0);

    data_ram ram_inst (
        .clk(clk),
        .write_enable(ram_write_enable),
        .address(address),
        .write_data(write_data),
        .read_data(ram_read_data)
    );

    // ------------------------------------------------
    // Izlazna memory-mapped periferija
    //
    // F4h = CPU OUTPUT REGISTER
    //
    // STORE na F4h upisuje cpu_output.
    // ------------------------------------------------
    always @(posedge clk or negedge reset_n) begin

        if (!reset_n) begin
            cpu_output <= 16'h0000;
        end
        else begin

            if (write_enable && (address == 8'hF4))
                cpu_output <= write_data;

        end

    end

    // ------------------------------------------------
    // Memory-mapped READ
    //
    // 00h-EFh = RAM
    // F0h     = keyboard
    // F1h     = score
    // F2h     = lives
    // F3h     = game status
    // F4h     = CPU output register
    // ------------------------------------------------
    always @(*) begin

        case (address)

            8'hF0:
                read_data = keyboard_status;

            8'hF1:
                read_data = score;

            8'hF2:
                read_data = lives;

            8'hF3:
                read_data = game_status;

            8'hF4:
                read_data = cpu_output;

            default:
                read_data = ram_read_data;

        endcase

    end

endmodule