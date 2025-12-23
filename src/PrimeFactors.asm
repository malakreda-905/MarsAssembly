.data 
msg: .asciiz "Enter number for prime factorization: " 
out: .asciiz "Prime Factors are: " 
space: .asciiz " " 

.text 
#show msg 
la $a0 , msg 
li $v0 , 4
syscall 

#take number
li $v0 , 5 
syscall 
move $t0 , $v0 #store number in t0 

#show out 
la $a0 , out
li $v0 , 4 
syscall 

li $t1 , 2 #first prime factor 
li $t2 , 1 #to compare 

factorize: 
beq $t0 , $t2 , end 
div $t0 , $t1 #divide number by prime factor 
mfhi $t4 
bnez $t4 , else  
#print the factor 
li $v0 , 1
move $a0 , $t1 
syscall 
#print space 
li $v0 , 4
la $a0 , space
syscall 
#update number with number / factor 
mflo $t0 
j factorize
else: 
#increment the factor 
addi $t1 , $t1 , 1 
j factorize 

end: 
li $v0 , 10
syscall 