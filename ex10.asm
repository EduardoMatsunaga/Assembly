.data
msg1:.asciiz"Digite um número inteiro: "
msg2:.asciiz"Digite outro numero inteiro: "
msg3:.asciiz"Resto da divisão: "
.text
main:
li $v0,4
la $a0,msg1
syscall
li $v0,5
syscall
add $t1,$v0,$zero

li $v0,4
la $a0,msg2
syscall
li $v0,5
syscall
add $t2,$v0,$zero

bgt $t1,$t2, A_maior

add $t3,$t2,$zero
add $t4,$t1,$zero

A_maior:
add $t3, $t1,$zero
add $t4, $t2,$zero

divisao:
div $t5, $t3, $t4
mul $t6, $t5, $t4
sub $t7, $3, $t6

li $v0, 4
la $a0, msg3
syscall
li $v0, 1
add $a0, $t7, $zero
syscall