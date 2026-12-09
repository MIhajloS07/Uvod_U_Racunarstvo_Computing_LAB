; ucitavanje broja 47 heksadekadno u registru R1
load R1, 47h
; ucitavanje broja 73 heksadekadno u registru R2
load R2, 73h
; instrukcije iz zadatka
ror R1, 1
xor R1, R1, R2
addi R1, R1, R2
; zavrsetak programa
halt