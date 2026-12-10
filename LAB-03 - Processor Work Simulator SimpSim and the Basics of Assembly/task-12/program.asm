; instrukcije iz zadatka
load R1, 0
load R2, 1
NextChar:addi R1, R1, R2
jmp NextChar
; zavrsetak programa
halt