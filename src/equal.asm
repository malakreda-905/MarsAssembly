#check if a == b 
.data 
a: .word 4
b: .word 4
c: .word 0 

.text 
main: 
lw $t0 , a
lw $t1 , b 

beq $t0 , $t1 , equal 
li $t2 , 0
sw $t2 , c  
j end 

equal: 
li $t2 , 1
sw $t2 , c 

end: 
li $v0 , 10 #system call for terminate 
syscall 