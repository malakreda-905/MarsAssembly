.data
#input: .word
input : .float 

.text 
#li $v0 , 5 #system call for taking integer input 
li $v0 , 6 #system call for float input 

syscall 

#sw $v0 , input # the input is stored into v0 reg, so we store it into memory (input) 
#lw $t0 , input # now the input value is stored in the memory and we want to load it into temp reg for using 

swc1 $f0 , input #store value in f0 in input memory variable 
lwc1 $f4 , input #load float data from input memory variable into f0 reg 