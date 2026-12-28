// pc.v — 8-bit Program Counter for Tiny CPU
module pc (
    input  wire       clk,
    input  wire       reset,
    input  wire       jump,
    input  wire [7:0] jump_addr,
    input  wire       halt,
    output reg  [7:0] addr
);

    always @(posedge clk) begin
        if (reset)
            addr <= 8'd0;
        else if (!halt) begin
            if (jump)
                addr <= jump_addr;
            else
                addr <= addr + 8'd1;
        end
    end

endmodule
