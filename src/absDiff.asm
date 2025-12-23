.text 
li $v0 , 5
syscall 
move $a0 , $v0 

li $v0 , 5
syscall 
move $a1 , $v0 

jal abs_diff 
move $a0 , $v0 

li $v0 , 1
syscall 

j end 

abs_diff: 
sub $v0 , $a0 , $a1 

bgez $v0 , cont 
li $t0 , -1 
mul $v0 , $v0 , $t0  
cont: 
jr $ra 

end: 
li $v0 , 10
syscall 