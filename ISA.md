# Tiny CPU — Instruction Set (ISA)

> Working blueprint. Edit this file as we refine the design.

## Machine shape
- **Data width:** 8 bits (each register and memory cell holds 0–255)
- **Registers:** 4 (`R0`, `R1`, `R2`, `R3`), addressed by 2 bits
- **Instruction width:** 16 bits
- **Instruction memory:** 16 instructions (`PC` is 4 bits)
- **Data memory:** 256 bytes, addressed by an 8-bit value from a register

## Instruction format
```text
15  14  13  12 | 11 10 | 9  8 | 7 ... 0
    opcode     |  rd   |  rs  |   imm / unused
```

## Opcode table (starter — change freely)

| Opcode | Assembly | Meaning |
|---|---|---|
| `0000` | `LDI Rd, imm` | `Rd <= imm` |
| `0001` | `ADD Rd, Rs` | `Rd <= Rd + Rs` |
| `0010` | `LD Rd, [Rs]` | `Rd <= Mem[Rs]` |
| `0011` | `ST [Rs], Rd` | `Mem[Rs] <= Rd` |
| `0100` | `JMP imm` | `PC <= imm` |
| `1111` | `HALT` | stop fetching |

**Ideas to add later:** `SUB`, `JZ` (jump if zero), `AND`, `OUT` (display a register).

## Control table (fill in as we go)

| Opcode | `reg_we` (write a register?) | `mem_we` (write memory?) | ALU op | Next `PC` |
|---|---|---|---|---|
| `0000` LDI | yes | no | pass imm | `PC + 1` |
| `0001` ADD | yes | no | `Rd + Rs` | `PC + 1` |
| `0010` LD | yes | no | pass mem | `PC + 1` |
| `0011` ST | no | yes | — | `PC + 1` |
| `0100` JMP | no | no | — | `imm` |
| `1111` HALT | no | no | — | stop |

## Notes / open questions
- (add anything you want to change or ask about here)
