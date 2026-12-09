load R1, 5d
load R2, 1d
load R0, 7d
Labela1: move RF, R1
addi R1, R1, R2
jmpEQ RF=R0, KrajProg
jmp Labela1
KrajProg:halt