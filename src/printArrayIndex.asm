.data 
array: .word 22,12,23,9,7 
index: .word 0 
msg: .asciiz "Enter the index from 0 to 4: " 
errmsg: .asciiz "Invalid Index!" 
out: .asciiz "array["
out2: .asciiz "] = " 
res: .word 0 

.text 
li $v0 , 4
la $a0 , msg 
syscall 

li $v0 , 5
syscall
sw $v0 , index
lw $t0 , index 
li $t4 , 4 

bltz $t0 , else 
bgt $t0 , $t4 , else 
la $t1 , array #base address 
sll $t0 , $t0 , 2 #offset 
add $t2 , $t1 , $t0 
lw $t3 , 0($t2) 
sw $t3 , res 

li $v0 , 4
la $a0 , out 
syscall 

li $v0 , 1
lw $a0 , index
syscall 

li $v0 , 4
la $a0 , out2 
syscall 

li $v0 , 1
lw $a0 , res
syscall
j end 

else: 
li $v0 , 4
la $a0 , errmsg 
syscall 

end: 
li $v0 , 10 
syscall 