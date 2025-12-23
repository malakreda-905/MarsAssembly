.data 
message: .asciiz "Enter a string: " 
input: .space 50 #store empty space for the input string 

.text 
li $v0 , 4 #system call for print string message 
la $a0 , message 
syscall 

li $v0 , 8 #system call for input string 
la $a0 , input #load address of string into a1
li $a1 , 50 #store maximum size of the input string 
syscall 