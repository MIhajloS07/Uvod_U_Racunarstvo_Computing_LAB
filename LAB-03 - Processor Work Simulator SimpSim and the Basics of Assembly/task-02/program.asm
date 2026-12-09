; ucitavanje decimalnih vrednosti u registre R1 i R2
load R1, 05
load R2, 08

; pravljenje komplementa dvoje od R2 kako bi oduzeli jer ne postoji funkcija za oduzimanje u SimpSim
load R0, 0xFF 
xor R2, R2, R0
load R0, 01
addi R2, R2, R0

addi R1, R1, R2
; zavrsetak programa
halt

