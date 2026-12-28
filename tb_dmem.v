`timescale 1ns/1ns
module tb_dmem;
    reg clk=0;
    reg we=0;
    reg [7:0] addr=0;
    reg [7:0] wdata=0;
    wire [7:0] rdata;

    dmem dut(.clk(clk), .we(we), .addr(addr), .wdata(wdata), .rdata(rdata));
    always #5 clk = ~clk;

    initial begin
        $dumpfile("build/dmem.vcd");
        $dumpvars(0, tb_dmem);
        #2; we=1; addr=8'd0; wdata=8'd15; #10; // store 15 at Mem[0]
        we=0; addr=8'd0; #10;                  // read back
        addr=8'd1; #10;                         // untouched
        $finish;
    end
    initial $monitor("t=%0t we=%b addr=%0d wdata=%0d rdata=%0d", $time, we, addr, wdata, rdata);
endmodule
