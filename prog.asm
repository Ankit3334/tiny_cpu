# Tiny CPU — first program
# Goal: compute 1 + 2 + 3 + 4 + 5 = 15 and store it in memory address 0
# Edit freely — this is your file.

#   opcode  rd  rs  imm        assembly
    LDI     R2, 0             # R2 = address 0
    LDI     R0, 1             # running sum = 1
    LDI     R1, 2
    ADD     R0, R1            # 3
    LDI     R1, 3
    ADD     R0, R1            # 6
    LDI     R1, 4
    ADD     R0, R1            # 10
    LDI     R1, 5
    ADD     R0, R1            # 15
    ST      [R2], R0          # Mem[0] = 15
    HALT
