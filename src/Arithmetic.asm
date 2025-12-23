.data
x: .word 200000
y: .word 17
z: .word 11


.text 
lw $t0 , x
lw $t1 , y
lw $t7 , z 

add $t3 , $t0 , $zero
sub $t2 , $t0 , $t1
mul $t4 , $t0 , $t1 
#mult $t0 , $t1
div $t1 , $t7

mflo $t5 #quotiont 
mfhi $t6 #remainder 

sll $t8 , $t7 , 2 #shift left logical * 2 

