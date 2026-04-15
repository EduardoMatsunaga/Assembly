.data
msg1:.asciiz"Digite a quantidade de camisetas pequenas: "
msg2:.asciiz"Digite a quantidade de camisetas medias: "
msg3:.asciiz"Digite a quantidade de camisetas grandes: "
msg4:.asciiz"Total (R$): "
.text
main:

#pequeno t1
li $v0,4
la $a0,msg1
syscall

li $v0,5
syscall
add $t1,$v0,$zero

#media t2
li $v0,4
la $a0,msg2
syscall

li $v0,5
syscall
add $t2,$v0,$zero

#grande t3
li $v0,4
la $a0,msg3
syscall

li $v0,5
syscall
add $t3,$v0,$zero

#total
mul $t1,$t1,10
mul $t2,$t2,12
mul $t3,$t3,15

add $t4,$t4,$t1
add $t4,$t4,$t2
add $t4,$t4,$t3

#print
li $v0,4
la $a0,msg4
syscall

li $v0,1
add $a0,$zero,$t4
syscall
