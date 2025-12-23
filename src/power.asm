.text 
li $v0 , 5 #read a 
syscall 
move $t0 , $v0 

li $v0 , 5 #read b 
syscall 
move $t1 , $v0

li $t2 , 1 #i  
move $t3 , $t0 #temp 
#calc a^b 
power: 
bge $t2 , $t1 , print 
mul $t0 , $t0 , $t3 
addi $t2 , $t2 , 1 #increment i 
j power 

print: 
li $v0 , 1
move $a0 , $t0 
syscall 
