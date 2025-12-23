# while(i <= 5){sum += i; i++;} 
.data 
sum: .word 0 
i: .word 1
n: .word 0 
msg : .asciiz "Enter the number: " 

.text 
li $v0 , 4
la $a0 , msg
syscall 

li $v0 , 5
syscall
sw $v0 , n 

lw $t0 , sum 
lw $t1 , i 
lw $t2 , n 

main: 
loop_start: 
bgt $t1 , $t2 , loop_end 
add $t0 , $t0 , $t1 
addi $t1 , $t1 , 1 
j loop_start 

loop_end: 
sw $t0 , sum 
li $v0 , 1
lw $a0 , sum 
syscall 
