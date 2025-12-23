.data
array: .word 10,20,30,40,0,90,14,9,-3
size: .word 9 
msg: .asciiz "Printing the array: " 
space: .asciiz " " 

.text 
li $v0 , 4
la $a0 , msg 
syscall 

la $t0 , array 
lw $t1 , size 
li $t2 , 0 #start index 

loop_start: 
bge $t2 , $t1 , end 
sll $t4 , $t2 , 2 
add $t3 , $t4 , $t0 
# print the number 
lw $a0 , 0($t3) 
li $v0 , 1 
syscall 
#print the space 
li $v0 , 4
la $a0 , space 
syscall 
#increment index 
addi $t2 , $t2 , 1 
j loop_start

end: 
li $v0 , 10 
syscall  


