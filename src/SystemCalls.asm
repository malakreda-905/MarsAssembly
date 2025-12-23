.data
message: .asciiz "Hello, Mars\n" 
char: .byte 'A' 
integer: .word 10
float: .float 9.8 
double: .double 100.1009 

.text 
#li $v0 , 1 # system call for integer 
#lw $a0 , integer # lw load word 

#li $v0 , 4 # system call for string 
#la $a0 , message # load address

#li $v0 , 2 # system call for float 
#l.s $f12 , float # load float 

#li $v0 , 3 #system call for double 
#l.d $f12 , double #load double 

#li $v0 , 11#system call for byte (char) 
#lb $a0 , char #load char 

syscall 