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

bgt $t1,$zero,positivo
li $t0, 3
mul $t2, $t0, $t1
j fim

positivo:
li $t0, 2
mul $t2, $t0,$t1

fim:
li $v0,4
la $a0,msg2
syscall
li $v0,1
add $a0,$t2,$zero
syscall
