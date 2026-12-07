; dodela vrednosti 5 registru R1
load R1, 05
; dodela vrednosti 8 registru R2
load R2, 08
;sabiranje R1 i R2, rezultat se cuva u registru R3 (5 + 8 = 13 = 0D heksadekadno)
addi R3, R1, R2
; zaustavljanje programa
halt