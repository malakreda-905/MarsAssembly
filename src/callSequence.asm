.text 
main: 
    li $v0 , 5 #read input 
    syscall 
    move $a0 , $v0 

    jal compute 
    move $a0 , $v0 
    li $v0 , 1 #print answer 
    syscall 

    j end 

compute:
    addi $sp, $sp, -4   # make space
    sw   $ra, 0($sp)    # save return address

    jal square
    move $t0, $v0

    addi $a0, $a0, -1
    jal square

    add  $v0, $v0, $t0

    lw   $ra, 0($sp)    # restore return address
    addi $sp, $sp, 4
    jr   $ra

 
square: 
    mul $v0 , $a0 , $a0 
    jr $ra 

end: 
    li $v0 , 10
    syscall 