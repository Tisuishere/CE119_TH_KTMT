.data 
	cach: .asciiz " "
.text
main:
	move $a0, $s0
	move $a1, $s1
	move $a2, $s2
	move $a3, $s3
	jal proc_example
	
	move $a0, $v0
	li $v0,1
	syscall
	
	li $v0,4
	la $a0,cach
	syscall
	
	move $a0, $v1
	li $v0,1
	syscall
	j exit
proc_example:
	addi $sp, $sp, -16
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s4, 8($sp)
	sw $s5, 16($sp)
	
	add $t0, $a0, $a1
	add $t1, $a2, $a3
	sub $s0, $t0, $t1
	move $v0, $s0
	
	lw $t0, 8($sp)
	lw $t1, 16($sp)
	sub $s1, $t0, $t1
	move $v1, $s1
	
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	addi $sp, $sp, 16
	
	jr $ra
exit:
