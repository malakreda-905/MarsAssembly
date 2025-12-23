.data
num1: .word 0 
num2: .word 0
msg1 : .asciiz "Enter number 1: "
msg2: .asciiz "Enter number 2: " 
out: .asciiz "Addition of two numbers: " 

.text 
li $v0 , 4
la $a0 , msg1
syscall 
li $v0 , 5
syscall 
move $t0 , $v0 #store num1 

li $v0 , 4
la $a0 , msg2
syscall 
li $v0 , 5
syscall 
move $t1 , $v0 #store num2 

li $v0 , 4
la $a0 , out 
syscall

main: 
move $a0 , $t0 
move $a1 , $t1  

jal add2 

move $a0 , $v0 
li $v0 , 1
syscall 
j end 

add2: 
add $v0 , $a0 , $a1 
jr $ra 

end: 
li $v0 , 10
syscall 