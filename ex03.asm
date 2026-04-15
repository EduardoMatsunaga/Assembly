.data
msg1:.asciiz"Digite as horas trabalhadas: "
msg2:.asciiz"Digite as horas extras: "
msg3:.asciiz"Digite a porcentagem de desconto: "
msg4:.asciiz"Salario liquido: R$ " 
.text
main:
#horas trabalhadas t1
li $v0,4
la $a0,msg1
syscall

li $v0,5
syscall
add $t1,$v0,$zero

#horas extras t2
li $v0,4
la $a0,msg2
syscall

li $v0,5
syscall
add $t2,$v0,$zero

#desconto t3
li $v0,4
la $a0,msg3
syscall

li $v0,5
syscall
add $t3,$v0,$zero

#salario liquido 
add $t4,$t4,10
add $t5,$t5,15
mul $t1,$t1,$t4   
mul $t2,$t2,$t5   
add $t0,$t0,$t1   
add $t0,$t0,$t2   
div $t3,$t0,$t3   
sub $t0,$t0,$t3

#print
li $v0,4
la $a0,msg4
syscall
li $v0,1
add $a0,$t0,$zero
syscall
