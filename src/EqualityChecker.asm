.data
inputA: .word 0
inputB: .word 0
str1: .asciiz "Enter number 1: " 
str2: .asciiz "Enter number 2: " 
out1: .asciiz "Equal :) " 
out2: .asciiz "Not Equal :(" 

.text 
# take input A 
li $v0 , 4
la $a0 , str1 
syscall 

li $v0 , 5
syscall 
sw $v0 , inputA 
lw $t0 , inputA

#take input B
li $v0 , 4
la $a0 , str2 
syscall 

li $v0 , 5
syscall
sw $v0 , inputB
lw $t1 , inputB

#check equality 
beq $t0 , $t1 , equal 
li $v0 , 4
la $a0 , out2 
syscall 
j end 

equal: 
li $v0 , 4
la $a0 , out1 
syscall 

end: 
li $v0 , 10 
syscall 