.data 
	nhap_n: .asciiz "Nhap n: "
	xuat: .asciiz "Chuoi fibonaci la: "
	cach: .asciiz " "
	endl: .asciiz "\n"
.text
main:
	li $v0, 4
	la $a0, nhap_n
	syscall
	
	li $v0, 5
	syscall
	move $t0, $v0
	
	li $v0, 4
	la $a0, xuat
	syscall
	
	li $t1, 0
in_day_fibo:
	bgt $t1, $t0, exit
	move $a0, $t1
	jal fibo 
	move $a0, $v0
	jal in_fib
	addi $t1, $t1, 1
	j in_day_fibo
fibo:
	addi $sp, $sp, -12
	sw $ra, 8($sp)
	sw $s0, 4($sp)
	sw $s1, 0($sp)	
	move $s0, $a0
	
	beq $s0, $zero, return_0
	li $v0, 1 
	ble $s0, 0x2, fiboExit
	addi $a0, $s0, -1 
	jal fibo
	
	move $s1, $v0 
	addi $a0, $s0, -2 
	jal fibo
	add $v0, $s1, $v0 
fiboExit:
	lw $ra, 8($sp)
	lw $s0, 4($sp)
	lw $s1, 0($sp)
	addi $sp, $sp, 12
	jr $ra
return_0:
	li $v0,0
	lw $ra, 8($sp)
	lw $s0, 4($sp)
	lw $s1, 0($sp)
	addi $sp, $sp, 12
	jr $ra
in_fib:	
	li $v0,1
	syscall
	
	li $v0,4
	la $a0,cach
	syscall
	jr $ra 
exit:
