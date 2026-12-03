module cpu (
    input  wire        clk,
    input  wire        reset_n,

    // ------------------------------------------------
    // External memory / I/O bus
    // ------------------------------------------------
    output wire [7:0]  bus_address,
    output wire [15:0] bus_write_data,
    output wire        bus_write_enable,
    input  wire [15:0] bus_read_data,

    // ------------------------------------------------
    // Debug
    // ------------------------------------------------
    input  wire [2:0]  debug_register_address,

    output wire [15:0] debug_register_data,
    output wire [15:0] debug_pc,
    output wire [15:0] debug_instruction,
    output wire        debug_zero_flag,
    output wire        halted
);

    wire [15:0] pc;
    wire [15:0] rom_data;
    wire [15:0] instruction;

    wire [3:0]  opcode;
    wire [2:0]  rd;
    wire [2:0]  rs;
    wire [7:0]  immediate;
    wire [11:0] jump_address;

    wire [15:0] register_data_a;
    wire [15:0] register_data_b;

    reg [15:0] register_write_data;

    wire [15:0] alu_result;
    wire        alu_zero;
    wire        alu_carry;

    wire        ir_load;
    wire        pc_enable;
    wire        pc_load;
    wire        register_write;
    wire        memory_write;
    wire        flags_write;

    wire [2:0] alu_operation;
    wire [1:0] writeback_select;

    reg zero_flag;
    reg carry_flag;

    wire [15:0] jump_target;

    localparam WB_ALU  = 2'b00;
    localparam WB_RAM  = 2'b01;
    localparam WB_MOVL = 2'b10;
    localparam WB_MOVH = 2'b11;

    // ------------------------------------------------
    // Jump target
    // ------------------------------------------------
    assign jump_target = {4'b0000, jump_address};

    // ------------------------------------------------
    // CPU bus
    //
    // LOAD / STORE koriste adresu iz registra Rs.
    // Kod STORE:
    //   podatak = Rd
    //   adresa  = Rs
    // ------------------------------------------------
    assign bus_address      = register_data_b[7:0];
    assign bus_write_data   = register_data_a;
    assign bus_write_enable = memory_write;

    // ------------------------------------------------
    // Program counter
    // ------------------------------------------------
    program_counter #(
        .WIDTH(16)
    ) pc_inst (
        .clk(clk),
        .reset_n(reset_n),
        .enable(pc_enable),
        .load(pc_load),
        .next_pc(jump_target),
        .pc(pc)
    );

    // ------------------------------------------------
    // Program ROM
    // ------------------------------------------------
    program_rom rom_inst (
        .address(pc[7:0]),
        .data(rom_data)
    );

    // ------------------------------------------------
    // Instruction register
    // ------------------------------------------------
    instruction_register ir_inst (
        .clk(clk),
        .reset_n(reset_n),
        .load(ir_load),
        .instruction_in(rom_data),
        .instruction_out(instruction)
    );

    // ------------------------------------------------
    // Instruction decoder
    // ------------------------------------------------
    instruction_decoder decoder_inst (
        .instruction(instruction),
        .opcode(opcode),
        .rd(rd),
        .rs(rs),
        .immediate(immediate),
        .jump_address(jump_address)
    );

    // ------------------------------------------------
    // Register file
    // ------------------------------------------------
    register_file register_file_inst (
        .clk(clk),
        .reset_n(reset_n),
        .write_enable(register_write),

        .read_address_a(rd),
        .read_address_b(rs),

        .write_address(rd),
        .write_data(register_write_data),

        .debug_address(debug_register_address),

        .read_data_a(register_data_a),
        .read_data_b(register_data_b),

        .debug_data(debug_register_data)
    );

    // ------------------------------------------------
    // ALU
    // ------------------------------------------------
    alu #(
        .WIDTH(16)
    ) alu_inst (
        .a(register_data_a),
        .b(register_data_b),
        .operation(alu_operation),

        .result(alu_result),
        .zero(alu_zero),
        .carry(alu_carry)
    );

    // ------------------------------------------------
    // Control unit
    // ------------------------------------------------
    control_unit control_unit_inst (
        .clk(clk),
        .reset_n(reset_n),

        .opcode(opcode),
        .zero_flag(zero_flag),

        .ir_load(ir_load),
        .pc_enable(pc_enable),
        .pc_load(pc_load),

        .register_write(register_write),
        .memory_write(memory_write),
        .flags_write(flags_write),

        .alu_operation(alu_operation),
        .writeback_select(writeback_select),

        .halted(halted)
    );

    // ------------------------------------------------
    // Write-back multiplexer
    // ------------------------------------------------
    always @(*) begin

        case (writeback_select)

            WB_ALU:
                register_write_data = alu_result;

            WB_RAM:
                register_write_data = bus_read_data;

            WB_MOVL:
                register_write_data =
                    {register_data_a[15:8], immediate};

            WB_MOVH:
                register_write_data =
                    {immediate, register_data_a[7:0]};

            default:
                register_write_data = 16'd0;

        endcase

    end

    // ------------------------------------------------
    // Flags
    // ------------------------------------------------
    always @(posedge clk or negedge reset_n) begin

        if (!reset_n) begin
            zero_flag  <= 1'b0;
            carry_flag <= 1'b0;
        end
        else if (flags_write) begin
            zero_flag  <= alu_zero;
            carry_flag <= alu_carry;
        end

    end

    // ------------------------------------------------
    // Debug
    // ------------------------------------------------
    assign debug_pc          = pc;
    assign debug_instruction = instruction;
    assign debug_zero_flag   = zero_flag;

endmodule