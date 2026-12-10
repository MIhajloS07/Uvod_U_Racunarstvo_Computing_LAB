; instrukcije programa
load R1, 15d
load R2, 4d
load R0, 5d
Labela1:load RF, [R1]
addi R1, R1, R2
jmpLE RF<=R0, KrajProg
jmp Labela1
KrajProg:halt