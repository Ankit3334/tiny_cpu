# Tiny CPU - How it works

## What this CPU is
- A tiny **8-bit, single-cycle** CPU (one instruction completes per clock tick, except halt stops progress).
- **16-bit instruction format:** `opcode(4) | rd(2) | rs(2) | imm(8)`.
- **Parts:** `pc.v` (program counter), `imem.v` (instruction ROM from `prog.hex`), `regfile.v` (R0-R3), `alu.v` (add/pass), `dmem.v` (256B data RAM), `cpu.v` (control + wiring).

## How it runs (data/control flow)
1. `PC` holds the current instruction address (starts at 0 on reset).
2. `IMEM[PC]` outputs the 16-bit instruction.
3. `cpu.v` decodes opcode/rd/rs/imm and asserts control signals (`reg_we`, `mem_we`, `jump`, `halt`, `alu_op`).
4. `regfile` provides operands (rd/rs); `alu` computes (or passes imm); `dmem` reads/writes data when needed.
5. Writeback: result goes to `Rd` (from ALU or from memory on `LD`).
6. Next PC: `PC+1` normally, `imm` on `JMP`, or frozen on `HALT`.

## Program proof (`prog.hex` / `prog.asm`)
Program computes `1 + 2 + 3 + 4 + 5 = 15` and stores it to `Mem[0]`.
- Trace result (iverilog): `R0=15, R1=5, R2=0, Mem[0]=15, halt=1` => **PASS**.

## 3 learning points
1. **Control signals are the "meaning" of an instruction.** The same datapath does different work depending on a few bits (e.g., `reg_we`/`mem_we`/`alu_op` decide whether we compute, load, store, or jump).
2. **Separation of parts makes debugging easy.** Simulating `pc`, then `imem`, then `pc+imem` fetch, then each block before `cpu.v` made the end-to-end bring-up straightforward.
3. **Data width/format details matter.** The ROM load failed at first because `prog.hex` used `0x` prefixes; `$readmemh` expects plain hex words for the chosen word width.
