.data
    n: .word 10
    array: .space 40
    msg: .asciiz "Enter number" 
    format: .asciiz ": " 

.text 
    lw $t0 , n #size 
    li $t2 , 1 #counter 
    la $t5 , array #load arr 
    li $t6 , 2 #div 

loop_start: 
    bgt $t2 , $t0 , true # if i > n , increasing array 
    #show msg 
    li $v0 , 4
    la $a0 , msg 
    syscall 
    #show counter 
    li $v0 , 1
    move $a0 , $t2
    syscall 
    #format 
    li $v0 , 4
    la $a0 , format 
    syscall
    #take number 
    li $v0 , 5
    syscall 
    subi $t3 , $t2 , 1 #0-index 
    sll $t1 , $t3 , 2 #calc offset 
    add $t4 , $t1 , $t5 #add offset to base 
    sw $v0 , 0($t4) #store number in array index  
    #compare with prev one 
    beqz $t3 , continue #if first element continue 
    addi $t6 , $t4 , -4 #compute location of prev element 
    lw $t7 , 0($t4)
    lw $t8 , 0($t6) 
    ble $t7 , $t8 , false #if a[1] <= a[0], break 
    continue: 
    addi $t2 , $t2 , 1 #increment counter 
    j loop_start 
false: 
    li $v0 , 1
    li $a0 , 0 
    syscall 
    j end 
true: 
    li $v0 , 1
    li $a0 , 1 
    syscall 
end: 
li $v0 , 10
syscall 