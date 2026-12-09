; ucitavanje 48 heksadecimalne vrednosti u registru R1
load R1, 48h
; ucitavanje 11 heksadecimalne vrednosti u registru R2
load R2, 11h
; niz naredbi iz zadatka
xor R3, R1, R2
ror R3, 1
; zavrsetak programa
halt