.data
n: .word 5 
array: .space 20 
msg: .asciiz "Enter number" 
newLine: .asciiz "\n" 

.text 
lw $t0 , n #size 
li $t1 , 0 #max value 
li $t2 , 1 #counter 
la $t5 , array #load arr 

loop_start: 
bgt $t2 , $t0 , end 
li $v0 , 4
la $a0 , msg 
syscall 
li $v0 , 1
move $a0 , $t2
syscall 
li $v0 , 5
syscall 
subi $t3 , $t2 , 1 #0-index 
sll $t3 , $t3 , 2 #calc offset 
add $t4 , $t3 , $t5 #add offset to base 
sw $v0 , 0($t4) #store number in array index 
blt $v0 , $t1 , continue 
move $t1 , $v0 #maintain maximum value 
continue: 
addi $t2 , $t2 , 1 
#newline
li $v0 , 4
la $a0 , newLine
syscall 
j loop_start 

end: 
li $v0 , 1
move $a0 , $t1
syscall 