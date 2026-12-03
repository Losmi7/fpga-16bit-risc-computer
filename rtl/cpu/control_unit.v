module control_unit (
    input  wire       clk,
    input  wire       reset_n,
    input  wire [3:0] opcode,
    input  wire       zero_flag,

    output reg        ir_load,
    output reg        pc_enable,
    output reg        pc_load,

    output reg        register_write,
    output reg        memory_write,
    output reg        flags_write,

    output reg  [2:0] alu_operation,
    output reg  [1:0] writeback_select,

    output reg        halted
);

    localparam STATE_FETCH      = 2'd0;
    localparam STATE_EXECUTE    = 2'd1;
    localparam STATE_LOAD_WRITE = 2'd2;
    localparam STATE_HALT       = 2'd3;

    localparam OP_NOP   = 4'h0;
    localparam OP_MOVL  = 4'h1;
    localparam OP_MOVH  = 4'h2;
    localparam OP_ADD   = 4'h3;
    localparam OP_SUB   = 4'h4;
    localparam OP_AND   = 4'h5;
    localparam OP_OR    = 4'h6;
    localparam OP_XOR   = 4'h7;
    localparam OP_SHL   = 4'h8;
    localparam OP_SHR   = 4'h9;
    localparam OP_LOAD  = 4'hA;
    localparam OP_STORE = 4'hB;
    localparam OP_CMP   = 4'hC;
    localparam OP_JMP   = 4'hD;
    localparam OP_JZ    = 4'hE;
    localparam OP_HALT  = 4'hF;

    localparam WB_ALU  = 2'b00;
    localparam WB_RAM  = 2'b01;
    localparam WB_MOVL = 2'b10;
    localparam WB_MOVH = 2'b11;

    reg [1:0] state;
    reg [1:0] next_state;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            state <= STATE_FETCH;
        else
            state <= next_state;
    end

    always @(*) begin
        ir_load          = 1'b0;
        pc_enable        = 1'b0;
        pc_load          = 1'b0;
        register_write   = 1'b0;
        memory_write     = 1'b0;
        flags_write      = 1'b0;
        alu_operation    = 3'b000;
        writeback_select = WB_ALU;
        halted           = 1'b0;

        next_state = state;

        case (state)

            STATE_FETCH: begin
                ir_load   = 1'b1;
                pc_enable = 1'b1;
                next_state = STATE_EXECUTE;
            end

            STATE_EXECUTE: begin
                case (opcode)

                    OP_NOP: begin
                        next_state = STATE_FETCH;
                    end

                    OP_MOVL: begin
                        register_write   = 1'b1;
                        writeback_select = WB_MOVL;
                        next_state       = STATE_FETCH;
                    end

                    OP_MOVH: begin
                        register_write   = 1'b1;
                        writeback_select = WB_MOVH;
                        next_state       = STATE_FETCH;
                    end

                    OP_ADD: begin
                        alu_operation  = 3'b000;
                        register_write = 1'b1;
                        flags_write    = 1'b1;
                        next_state     = STATE_FETCH;
                    end

                    OP_SUB: begin
                        alu_operation  = 3'b001;
                        register_write = 1'b1;
                        flags_write    = 1'b1;
                        next_state     = STATE_FETCH;
                    end

                    OP_AND: begin
                        alu_operation  = 3'b010;
                        register_write = 1'b1;
                        flags_write    = 1'b1;
                        next_state     = STATE_FETCH;
                    end

                    OP_OR: begin
                        alu_operation  = 3'b011;
                        register_write = 1'b1;
                        flags_write    = 1'b1;
                        next_state     = STATE_FETCH;
                    end

                    OP_XOR: begin
                        alu_operation  = 3'b100;
                        register_write = 1'b1;
                        flags_write    = 1'b1;
                        next_state     = STATE_FETCH;
                    end

                    OP_SHL: begin
                        alu_operation  = 3'b110;
                        register_write = 1'b1;
                        flags_write    = 1'b1;
                        next_state     = STATE_FETCH;
                    end

                    OP_SHR: begin
                        alu_operation  = 3'b111;
                        register_write = 1'b1;
                        flags_write    = 1'b1;
                        next_state     = STATE_FETCH;
                    end

                    OP_LOAD: begin
                        next_state = STATE_LOAD_WRITE;
                    end

                    OP_STORE: begin
                        memory_write = 1'b1;
                        next_state   = STATE_FETCH;
                    end

                    OP_CMP: begin
                        alu_operation = 3'b001;
                        flags_write   = 1'b1;
                        next_state    = STATE_FETCH;
                    end

                    OP_JMP: begin
                        pc_load    = 1'b1;
                        next_state = STATE_FETCH;
                    end

                    OP_JZ: begin
                        if (zero_flag)
                            pc_load = 1'b1;

                        next_state = STATE_FETCH;
                    end

                    OP_HALT: begin
                        next_state = STATE_HALT;
                    end

                    default: begin
                        next_state = STATE_FETCH;
                    end

                endcase
            end

            STATE_LOAD_WRITE: begin
                register_write   = 1'b1;
                writeback_select = WB_RAM;
                next_state       = STATE_FETCH;
            end

            STATE_HALT: begin
                halted     = 1'b1;
                next_state = STATE_HALT;
            end

            default: begin
                next_state = STATE_FETCH;
            end

        endcase
    end

endmodule