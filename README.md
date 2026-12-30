# Tiny CPU — 8-bit, single-cycle (Verilog)

Verilog RTL + testbenches for an 8-bit single-cycle CPU. Proves RTL design,
instruction decoding, datapath wiring and iverilog/GTKWave verification.

## What it does
- 16-bit instruction format: opcode(4) | rd(2) | rs(2) | imm(8)
- Modules: pc.v (program counter), imem.v (instruction ROM from prog.hex),
  regfile.v (R0-R3), alu.v (add/pass), dmem.v (256 B RAM), cpu.v (control + wiring)
- Program in prog.hex computes 1 + 2 + 3 + 4 + 5 = 15 and stores it to Mem[0]

## How to simulate
iverilog -o build/cpu_tb.out tb_cpu.v cpu.v pc.v imem.v regfile.v alu.v dmem.v
vvp build/cpu_tb.out

## Measured result
PASS: Mem[0] == 15 and CPU halted (R0=15, R1=5, R2=0, halt=1)
See docs/sim_output.txt for the full simulation log.

## What I learned
$readmemh initially failed because prog.hex used 0x prefixes;
$readmemh expects plain hex words. Removing the prefixes fixed ROM loading.

## Skills demonstrated
Verilog RTL, control-signal decoding, register file + RAM, testbench writing, wave debugging, Linux CLI

## Architecture Overview
```mermaid
graph TD
    PC[Program Counter] -->|Address| IMEM[Instruction Memory]
    IMEM -->|Instruction| CPU[Control + Decoder]
    CPU -->|Read Addr| RF[Register File]
    CPU -->|ALU Op| ALU[Arithmetic Logic Unit]
    RF -->|Operand A, B| ALU
    ALU -->|Result| RF
    ALU -->|Address/Data| DMEM[Data Memory]
    CPU -->|Write Enable| DMEM
