.data
msg1:.asciiz"Digite um numero inteiro: "
msg2:.asciiz"Digite um outro numero inteiro: "
msg3:.asciiz"Valor Invalido"
msg4:.asciiz"Resultado: "
.text
main:
A:
li $v0,4
la $a0,msg1
syscall
li $v0,5
syscall
add $t1,$v0,$zero

B:
li $v0,4
la $a0,msg2
syscall
li $v0,5
syscall
add $t2,$v0,$zero

beqz $t2, invalido
j divisao

invalido: 
li $v0, 4
la $a0, msg3
syscall
j B

divisao:
div $t3, $t1, $t2
li $v0,4
la $a0,msg4
syscall
li $v0,1
add $a0,$t3,$zero
syscall
