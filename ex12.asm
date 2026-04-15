.data
msg1:.asciiz"Digite sua altura (cm): "
msg2:.asciiz"Menor altura: "
msg3:.asciiz"Maior altura: "
.text
main:
li $t0,15
li $v0, 4
la $a0, msg1
syscall

li $v0, 5
syscall
add $t1, $v0, $zero

add $t2, $t1, $zero
add $t3, $t1, $zero
add $t0, $t0,-1

laco:
beqz $t0,fim

li $v0,4
la $a0,msg1
syscall
li $v0,5
syscall
add $t1,$v0,$zero

blt $t1, $t2, menor
bgt $t1, $t3, maior
j continua

menor: 
add $t2, $t1, $zero
j continua

maior:
add $t3, $t1,$zero

continua:
add $t0,$t0,-1
j laco

fim:
li $v0,4
la $a0,msg2
syscall
li $v0,1
add $a0, $t2, $zero
syscall

li $v0,4
la $a0,msg3
syscall
li $v0,1
add $a0, $t3, $zero
syscall
 