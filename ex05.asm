.data
msg1:.asciiz"Digite o valor do cateto: "
msg2:.asciiz"Digite o valor do cateto: "
msg3:.asciiz"A hipotenusa vale: "
.text
main:
li $v0,4
la $a0,msg1
syscall
li $v0,5
syscall
add $t1,$v0, $zero

li $v0,4
la $a0,msg2
syscall
li $v0,5
syscall
add $t2,$v0,$zero

mul $t3, $t1, $t1
mul $t4, $t2, $t2
add $t5,$t4,$t3

li $v0,4
la $a0,msg3
syscall
li $v0,1
add $a0,$t5,$zero
syscall
