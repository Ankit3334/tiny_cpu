`timescale 1ns/1ns

module tb_fetch;
    reg        clk = 0;
    reg        reset = 0;
    reg        jump = 0;
    reg [7:0]  jump_addr = 8'd0;
    reg        halt = 0;
    wire [7:0] pc_addr;
    wire [15:0] instr;

    pc u_pc (
        .clk(clk),
        .reset(reset),
        .jump(jump),
        .jump_addr(jump_addr),
        .halt(halt),
        .addr(pc_addr)
    );

    imem u_imem (
        .addr(pc_addr),
        .instr(instr)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("build/fetch.vcd");
        $dumpvars(0, tb_fetch);

        reset = 1; #10;
        reset = 0; #80;   // fetch a few instructions
        halt = 1;  #10;
        $finish;
    end

    initial begin
        $monitor("t=%0t pc=%0d instr=%h", $time, pc_addr, instr);
    end
endmodule
