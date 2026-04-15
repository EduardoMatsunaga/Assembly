.data
msg1:.asciiz"Digite a base maior do trapézio: "
msg2:.asciiz"Digite a base menor do trapezio: "
msg3:.asciiz"Digite a altura do trapezio: "
msg4:.asciiz"Area do trapezio: "
.text
main:
#base maior t1
li $v0,4
la $a0,msg1
syscall
li $v0,5
syscall
add $t1,$v0,$zero

#base menor t2
li $v0,4
la $a0,msg2
syscall
li $v0,5
syscall
add $t2,$v0,$zero

#altura t3
li $v0,4
la $a0,msg3
syscall
li $v0,5
syscall
add $t3,$v0,$zero

#area 
add $t4,$t4,2
add $t0,$t0,$t1
add $t0,$t0,$t2
mul $t0,$t0,$t3
div $t0,$t0,$t4 

li $v0,4
la $a0,msg4
syscall
li $v0,1
add $a0,$t0,$zero
syscall
