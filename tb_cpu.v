`timescale 1ns/1ns
module tb_cpu;
    reg clk = 0;
    reg reset = 0;
    wire halt;
    wire [7:0] pc_addr;
    wire [15:0] instr;
    wire [7:0] dbg_r0, dbg_r1, dbg_r2, dbg_mem0;

    cpu dut(
        .clk(clk), .reset(reset), .halt(halt),
        .pc_addr(pc_addr), .instr(instr),
        .dbg_r0(dbg_r0), .dbg_r1(dbg_r1), .dbg_r2(dbg_r2), .dbg_mem0(dbg_mem0)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("build/cpu.vcd");
        $dumpvars(0, tb_cpu);
        reset = 1; #10;
        reset = 0;

        // run until halt or timeout
        repeat (40) @(posedge clk);
        $display("RESULT pc=%0d instr=%h R0=%0d R1=%0d R2=%0d Mem[0]=%0d halt=%b",
                 pc_addr, instr, dbg_r0, dbg_r1, dbg_r2, dbg_mem0, halt);
        if (dbg_mem0 == 8'd15 && halt == 1'b1)
            $display("PASS: Mem[0] == 15 and CPU halted");
        else
            $display("FAIL: expected Mem[0]==15 and halt==1");
        $finish;
    end

    initial begin
        $monitor("t=%0t pc=%0d instr=%h R0=%0d R1=%0d R2=%0d Mem0=%0d halt=%b",
                 $time, pc_addr, instr, dbg_r0, dbg_r1, dbg_r2, dbg_mem0, halt);
    end
endmodule
