load R1, 0Ah
load R2, [R1]
load R3, 04d
addi R4, R2, R3
halt
db 1,2,3,4,5