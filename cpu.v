// cpu.v - Tiny CPU top (single-cycle, educational)
module cpu #(
    parameter MEM_FILE = "prog.hex"
) (
    input  wire clk,
    input  wire reset,
    output wire halt,
    output wire [7:0] pc_addr,
    output wire [15:0] instr,
    output wire [7:0] dbg_r0,
    output wire [7:0] dbg_r1,
    output wire [7:0] dbg_r2,
    output wire [7:0] dbg_mem0
);
    // decode
    wire [3:0] opcode = instr[15:12];
    wire [1:0] rd     = instr[11:10];
    wire [1:0] rs     = instr[9:8];
    wire [7:0] imm    = instr[7:0];

    localparam OP_LDI  = 4'b0000;
    localparam OP_ADD  = 4'b0001;
    localparam OP_LD   = 4'b0010;
    localparam OP_ST   = 4'b0011;
    localparam OP_JMP  = 4'b0100;
    localparam OP_HALT = 4'b1111;

    // control
    wire is_ldi  = (opcode == OP_LDI);
    wire is_add  = (opcode == OP_ADD);
    wire is_ld   = (opcode == OP_LD);
    wire is_st   = (opcode == OP_ST);
    wire is_jmp  = (opcode == OP_JMP);
    wire is_halt = (opcode == OP_HALT);

    wire reg_we = is_ldi | is_add | is_ld;
    wire mem_we = is_st;
    wire jump   = is_jmp;
    assign halt = is_halt;

    // ALU op: 00=add, 01=passA, 10=passB(imm)
    wire [1:0] alu_op = is_add ? 2'b00 : 2'b10; // LDI uses passB; others don't matter

    // datapath wires
    wire [7:0] rdata1, rdata2;
    wire [7:0] alu_y;
    wire [7:0] mem_rdata;
    wire [7:0] wb_data = is_ld ? mem_rdata : alu_y;

    // memory address: for LD/ST use rs register value
    wire [7:0] dmem_addr = rdata2;

    pc u_pc (
        .clk(clk), .reset(reset), .jump(jump),
        .jump_addr(imm), .halt(halt), .addr(pc_addr)
    );

    imem #(.MEM_FILE(MEM_FILE)) u_imem (
        .addr(pc_addr), .instr(instr)
    );

    regfile u_regfile (
        .clk(clk), .we(reg_we), .waddr(rd), .wdata(wb_data),
        .raddr1(rd), .raddr2(rs),
        .rdata1(rdata1), .rdata2(rdata2)
    );

    alu u_alu (
        .op(alu_op), .a(rdata1), .b(is_ldi ? imm : rdata2), .y(alu_y)
    );

    dmem u_dmem (
        .clk(clk), .we(mem_we), .addr(dmem_addr), .wdata(rdata1), .rdata(mem_rdata)
    );

    // debug taps (directly expose R0-R2 and Mem[0] by peeking internal arrays)
    assign dbg_r0 = u_regfile.regs[0];
    assign dbg_r1 = u_regfile.regs[1];
    assign dbg_r2 = u_regfile.regs[2];
    assign dbg_mem0 = u_dmem.mem[0];
endmodule
