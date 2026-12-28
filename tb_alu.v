`timescale 1ns/1ns
module tb_alu;
    reg [1:0] op;
    reg [7:0] a,b;
    wire [7:0] y;
    alu dut(.op(op), .a(a), .b(b), .y(y));
    initial begin
        $dumpfile("build/alu.vcd");
        $dumpvars(0, tb_alu);
        op=2'b00; a=8'd1; b=8'd2; #10; // add
        op=2'b00; a=8'd10; b=8'd5; #10; // add
        op=2'b01; a=8'd99; b=8'd0; #10; // passa
        op=2'b10; a=8'd0; b=8'd77; #10; // passb
        $finish;
    end
    initial $monitor("t=%0t op=%b a=%0d b=%0d y=%0d", $time, op, a, b, y);
endmodule
