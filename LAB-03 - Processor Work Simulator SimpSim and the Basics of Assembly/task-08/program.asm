; ucitavanje broja 4F heksadekadno u registar R1
load R1, 4Fh
; ucitavanje broja 15 heksadekadno u registar R2
load R2, 15h
; instrukcije iz zadatka
and R3, R1, R2
ror R3, 3
; zavrsetak programa
halt