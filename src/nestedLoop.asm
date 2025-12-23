.data
newline: .byte 10        # ASCII code for '\n'

.text
main:
    # ---------------------------
    # Read n from the user
    # ---------------------------
    li   $v0, 5           # syscall 5: read integer
    syscall
    move $t0, $v0         # t0 = n

    # ---------------------------
    # Outer loop: i = 1 to n
    # ---------------------------
    li   $t1, 1           # t1 = i = 1

outer_loop:
    bgt  $t1, $t0, end   # if i > n → end program

    # ---------------------------
    # Inner loop: j = 1 to n
    # ---------------------------
    li   $t2, 1           # t2 = j = 1

inner_loop:
    bgt  $t2, $t0, new_line  # if j > n → go to next row

    # ---------------------------
    # Calculate i * j
    # ---------------------------
    mul  $t3, $t1, $t2   # t3 = i * j

    # ---------------------------
    # Print the result
    # ---------------------------
    move $a0, $t3        # argument = i * j
    li   $v0, 1          # syscall 1: print integer
    syscall

    # ---------------------------
    # Print a space (optional)
    # ---------------------------
    li   $a0, 32         # ASCII space
    li   $v0, 11         # syscall 11: print character
    syscall

    addi $t2, $t2, 1     # j++
    j    inner_loop

new_line:
    # ---------------------------
    # Print newline after each row
    # ---------------------------
    li   $a0, 10         # ASCII '\n'
    li   $v0, 11         # syscall 11
    syscall

    addi $t1, $t1, 1     # i++
    j    outer_loop

end:
    # ---------------------------
    # Exit program
    # ---------------------------
    li   $v0, 10         # syscall 10: exit
    syscall
