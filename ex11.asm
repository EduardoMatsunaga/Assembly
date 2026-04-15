.data
msg1:.asciiz"Digite um numero entre 0 a 100 (ou negativo para encerrar o programa): "
msg2:.asciiz"Numero entre 0 a 25: "
msg3:.asciiz"Numero entre 26 a 50: "
msg4:.asciiz"Numero entre 51 a 75: "
msg5:.asciiz"Numero entre 76 a 100: "
.text
main:
li $t0,0
li $t1,0
li $t2,0
li $t3,0

laco: 
li $v0,4
la $a0,msg1
syscall
li $v0,5
syscall
add $t4,$v0,$zero

bltz $t4,fim

li $t5,25 
ble $t4, $t5, num25

li $t5,50
ble $t4, $t5, num50

li $t5,75
ble $t4,$t5,num75

li $t5,100
ble $t4,$t5,num100

num25: 
add $t0,$t0,1
j laco

num50: 
add $t1,$t1,1
j laco

num75:
add $t2, $t2,1
j laco

num100:
add $t3,$t3,1
j laco

fim:
li $v0,4
la $a0,msg2
syscall
li $v0,1
add $a0,$t0,$zero
syscall

li $v0,4
la $a0,msg3
syscall
li $v0,1
add $a0,$t1,$zero
syscall

li $v0,4
la $a0,msg4
syscall
li $v0,1
add $a0,$t2,$zero
syscall

li $v0,4
la $a0,msg5
syscall
li $v0,1
add $a0,$t3,$zero
syscall

