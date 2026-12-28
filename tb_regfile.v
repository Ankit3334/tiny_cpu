`timescale 1ns/1ns

module tb_regfile;
    reg        clk = 0;
    reg        we = 0;
    reg  [1:0] waddr = 0;
    reg  [7:0] wdata = 0;
    reg  [1:0] raddr1 = 0;
    reg  [1:0] raddr2 = 0;
    wire [7:0] rdata1;
    wire [7:0] rdata2;

    regfile dut (
        .clk(clk), .we(we), .waddr(waddr), .wdata(wdata),
        .raddr1(raddr1), .raddr2(raddr2),
        .rdata1(rdata1), .rdata2(rdata2)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("build/regfile.vcd");
        $dumpvars(0, tb_regfile);

        // write R0 = 15
        #2; we = 1; waddr = 2'd0; wdata = 8'd15;
        // write R1 = 3
        #10; waddr = 2'd1; wdata = 8'd3;
        #10; we = 0;

        // read R0 and R1
        raddr1 = 2'd0; raddr2 = 2'd1; #10;
        // read R2 (should be 0)
        raddr1 = 2'd2; raddr2 = 2'd0; #10;
        $finish;
    end

    initial begin
        $monitor("t=%0t we=%b waddr=%0d wdata=%0d r1(R%0d)=%0d r2(R%0d)=%0d",
                 $time, we, waddr, wdata, raddr1, rdata1, raddr2, rdata2);
    end
endmodule
