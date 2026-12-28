// imem.v - 256-word instruction ROM for Tiny CPU
// Loads 16-bit instruction words from MEM_FILE (default prog.hex).
module imem #(
    parameter MEM_FILE = "prog.hex"
) (
    input  wire [7:0]  addr,
    output wire [15:0] instr
);
    reg [15:0] mem [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            mem[i] = 16'hF000; // unused addresses = HALT (safe default)
        $readmemh(MEM_FILE, mem);
    end

    assign instr = mem[addr];
endmodule
