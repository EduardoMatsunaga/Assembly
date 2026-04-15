.data
msg1:.asciiz"Digite o valor de A: "
msg2:.asciiz"Digite o valor de B: "
msg3:.asciiz"Resultado: "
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

beq $t1,$t2, soma

multiplicacao:
mul $t0,$t1,$t2
j fim

soma: 
add $t0,$t1,$t2

fim:
li $v0,4
la $a0,msg3
syscall
li $v0,1
add $a0,$t0,$zero
syscall
