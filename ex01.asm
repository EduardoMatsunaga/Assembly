.data 
msg1:.asciiz"Digite a largura do retangulo: "
msg2:.asciiz"Digite a comprimento do retangulo: " 
msg3:.asciiz"Area total = "
.text
main:

#largura 
li $v0,4 
la $a0, msg1
syscall 

li $v0,5 
syscall 
add $t2,$v0,$zero 

#comprimento
li $v0,4
la $a0, msg2
syscall

li $v0,5 
syscall
add $t1,$v0,$zero

#area
li $t0,0
mul $t0, $t2, $t1

#print
li $v0,1
add $a0,$t0,$zero
syscall

li $v0,4
la $a0,msg3 
syscall 