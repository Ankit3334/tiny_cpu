`timescale 1ns/1ns
module tb_before_rom;
    reg [7:0] addr;
    wire [15:0] instr;
    reg [15:0] mem [0:255];
    initial $readmemh("prog_jmp.hex", mem);
    assign instr = mem[addr];
    initial begin
        addr = 8'd0; #10;
        addr = 8'd200; #10; // unprogrammed address
        $display("BEFORE: addr=%0d instr=%h (X = illegal opcode)", addr, instr);
        $finish;
    end
endmodule
