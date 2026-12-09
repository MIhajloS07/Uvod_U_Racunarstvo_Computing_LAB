load R1, 8d
load R2, -1d
load R0, 5d
Labela1:load RF, [R1]
addi R1, R1, R2
jmpEQ RF=R0, KrajProg
jmp Labela1
KrajProg:halt