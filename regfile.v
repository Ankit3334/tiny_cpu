// regfile.v - 4 x 8-bit registers (R0-R3) for Tiny CPU
module regfile (
    input  wire       clk,
    input  wire       we,
    input  wire [1:0] waddr,
    input  wire [7:0] wdata,
    input  wire [1:0] raddr1,
    input  wire [1:0] raddr2,
    output wire [7:0] rdata1,
    output wire [7:0] rdata2
);
    reg [7:0] regs [0:3];

    integer i;
    initial begin
        for (i = 0; i < 4; i = i + 1)
            regs[i] = 8'd0;
    end

    assign rdata1 = regs[raddr1];
    assign rdata2 = regs[raddr2];

    always @(posedge clk) begin
        if (we)
            regs[waddr] <= wdata;
    end
endmodule
