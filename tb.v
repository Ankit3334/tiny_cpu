`timescale 1ns/1ns

module tb_pc;
    reg        clk       = 0;
    reg        reset     = 0;
    reg        jump      = 0;
    reg  [7:0] jump_addr = 0;
    reg        halt      = 0;
    wire [7:0] addr;

    pc dut (
        .clk       (clk),
        .reset     (reset),
        .jump      (jump),
        .jump_addr (jump_addr),
        .halt      (halt),
        .addr      (addr)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("build/pc.vcd");
        $dumpvars(0, tb_pc);

        reset = 1; #10;
        reset = 0; #20;
        jump = 1; jump_addr = 8'd42; #10;
        jump = 0; #10;
        halt = 1; #20;
        $finish;
    end
endmodule
