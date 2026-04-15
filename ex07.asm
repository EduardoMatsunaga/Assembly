.data
msg1:.asciiz"Digite um numero: "
msg2:.asciiz"Resultado: "
.text
main:
li $v0,4
la $a0,msg1
syscall
li $v0,5
syscall
add $t1,$v0,$zero

rem $t2,$t1,2
beq $t2,$zero,soma

add $t3,$t1,8
j fim

soma:
add $t3, $t1, 5
j fim

fim:
li $v0,4
la $a0,msg2
syscall
li $v0,1
add $a0,$t3,$zero
syscall
 