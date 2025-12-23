.data
msg: .asciiz "Enter number for prime check: " 
#prime: .asciiz "Prime"
#notPrime: .asciiz "Not prime" 

.text
li $v0 , 4
la $a0 , msg 
syscall 

#take input
li $v0 , 5
syscall 
move $t0 , $v0 #number 

li $t1 , 2 #divisor 

factorize: 
beq $t1 , $t0 , p 
div $t0 , $t1 
mfhi $t2 #reminder 
beqz $t2 , n 
addi $t1 , $t1 , 1 #increment divisor 
j factorize 
p: 
li $v0 , 1
li $a0 , 1
syscall
j end 
n: 
li $v0 , 1
li $a0 , 0
syscall
end: 
li $v0 , 10
syscall 



