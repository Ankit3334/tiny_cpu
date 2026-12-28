`timescale 1ns/1ns
module tb_jmp;
    reg clk = 0;
    reg reset = 0;
    wire halt;
    wire [7:0] pc_addr;
    wire [15:0] instr;
    wire [7:0] dbg_r0, dbg_r1, dbg_r2, dbg_mem0;

    cpu #(.MEM_FILE("prog_jmp.hex")) dut(
        .clk(clk), .reset(reset), .halt(halt),
        .pc_addr(pc_addr), .instr(instr),
        .dbg_r0(dbg_r0), .dbg_r1(dbg_r1), .dbg_r2(dbg_r2), .dbg_mem0(dbg_mem0)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("build/jmp.vcd");
        $dumpvars(0, tb_jmp);
        reset = 1; #10;
        reset = 0;
        repeat (30) @(posedge clk);
        $display("JMP RESULT pc=%0d instr=%h R0=%0d R1=%0d R2=%0d Mem[0]=%0d halt=%b",
                 pc_addr, instr, dbg_r0, dbg_r1, dbg_r2, dbg_mem0, halt);
        if (dbg_r0 == 8'd1 && dbg_r1 == 8'd7 && dbg_mem0 == 8'd1 && halt == 1'b1)
            $display("PASS: JMP skipped LDI R0,99; R0=1 R1=7 Mem[0]=1 halt=1");
        else
            $display("FAIL");
        $finish;
    end

    initial begin
        $monitor("t=%0t pc=%0d instr=%h R0=%0d R1=%0d R2=%0d Mem0=%0d halt=%b",
                 $time, pc_addr, instr, dbg_r0, dbg_r1, dbg_r2, dbg_mem0, halt);
    end
endmodule
