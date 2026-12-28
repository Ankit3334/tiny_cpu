`timescale 1ns/1ns

module tb_imem;
    reg  [7:0]  addr;
    wire [15:0] instr;

    imem dut (
        .addr  (addr),
        .instr (instr)
    );

    initial begin
        $dumpfile("build/imem.vcd");
        $dumpvars(0, tb_imem);

        addr = 8'd0;  #10;
        addr = 8'd1;  #10;
        addr = 8'd2;  #10;
        addr = 8'd10; #10; // ST [R2], R0
        addr = 8'd11; #10; // HALT
        $finish;
    end

    initial begin
        $monitor("t=%0t addr=%0d instr=%h", $time, addr, instr);
    end
endmodule
