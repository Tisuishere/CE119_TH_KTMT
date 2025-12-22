.data
	print: .asciiz "The factorial of 10 is: "
.text
main:
	li $v0,4
	la $a0,print
	syscall
	
	li $a0,10
	li $v0,1
	
	jal fact
	
	move $a0,$v0
	li $v0,1
	syscall
	
	j exit
fact:
	addi $sp, $sp, -4
	sw $ra,0($sp)
	beq $a0,1,return
	add $v0, $v0, $a0
	addi $a0,$a0,-1
	jal fact
return: 
	lw $ra, 0($sp)
	addi $sp,$sp,4
	jr $ra
exit:
