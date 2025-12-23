.data
space: .asciiz " " 
.text 
    #read a
    li $v0 , 5
    syscall 
    move $t0 , $v0 
    
    #read b
    li $v0 , 5
    syscall 
    move $t1 , $v0 
    
    li $t2 , 0 #result 
    
division:
    blt $t0 , $t1 , print #if a < b, end 
    sub $t0 , $t0 , $t1 
    addi $t2 , $t2 , 1 #increment result 
    j division 
print: 
    li $v0 , 1 
    move $a0 , $t2 #print result 
    syscall 
    
    li $v0 , 4 
    la $a0 , space #print space 
    syscall 
    
    li $v0 , 1 
    move $a0 , $t0 #print reminder  
    syscall 
    
exit: 
li $v0 , 10
syscall 
    