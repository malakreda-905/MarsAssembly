.text
li $a0 , 10 
li $a1 , 20 
li $a2 , 30 
li $a3 , 40
li $t0 , 50 
li $t1 , 60 
addi $sp , $sp , -8 
#sw $t0 , 0($sp)
#sw $t1 , 4($sp) 

jal add5 

addi $sp , $sp , 8 
move $a0 , $v0 
li $v0 , 1
syscall 

j end 

add5: 
#lw $t0 , 0($sp) 
#lw $t1 , 4($sp) 

add $v0 , $a0 , $a1 
add $v0 , $v0 , $a2 
add $v0 , $v0 , $a3
add $v0 , $v0 , $t0 
add $v0 , $v0 , $t1 

jr $ra 

end: 
li $v0 , 10
syscall  