.data 
msg: .asciiz "Enter the number: " 
n: .word 0 
i: .word 2 
res: .word 1 
out2: .asciiz "! = " 

.text 
#show message 
li $v0 , 4
la $a0 , msg 
syscall 

#take number 
li $v0 , 5 
syscall 
sw $v0 , n 
lw $t0 , n 
lw $t1 , i 
lw $t2 , res 

#calculate factorial 
loop_start: 
bgt $t1 , $t0, loop_end 
mult $t2 , $t1 
mflo $t2 
addi $t1 , $t1 , 1 
j loop_start

loop_end: 
sw $t2 , res 

li $v0 , 1 
lw $a0 , n
syscall 

li $v0 , 4 
la $a0 , out2
syscall 

li $v0 , 1 
lw $a0 , res
syscall 