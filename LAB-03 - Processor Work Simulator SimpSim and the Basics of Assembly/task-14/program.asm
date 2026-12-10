; instrukcije iz zadatka
load R1, 5d
load R2, 3d
load R0, 15d
Labela1:load RF, [R1]
addi R1, R1, R2
jmpLE RF<=R0, KrajProg
jmp Labela1
KrajProg:halt