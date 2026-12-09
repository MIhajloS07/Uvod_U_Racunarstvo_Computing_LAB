; ucitavanje heksadekadne vredosti 48 u registar R1
load R1, 48h
; ucitavanje heksadekadne vredosti 77 u registar R2
load R2, 77h
; instrukcije iz zadatka
or R1, R1, R2
ror R1, 2
; zavrsetak programa
halt