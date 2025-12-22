.data
	array: .space 4000
	nhap_n: .asciiz "Nhap so luong phan tu mang A: "
	nhap_i: .asciiz "Nhap phan tu thu "
	nhap_i_1: .asciiz "Nhap i: "
	nhap_j: .asciiz "Nhap j: "
	endl: .asciiz "\n"
	khoang_cach: .asciiz " "
.text
main:
	li $v0, 4
	la $a0, nhap_n
	syscall

	li $v0, 5
	syscall
	move $t0, $v0		# $t0 = n

	li $t1, 0		# $t1 = i
	la $t2, array		# $t2 = A[]
nhap_phan_tu:
	li $v0, 4
	la $a0, nhap_i
	syscall

	li $v0, 1
	addi $s0, $t1, 1
	move $a0, $s0		# Phan tu thu i+1
	syscall
	
	li $v0, 4
	la $a0, khoang_cach
	syscall

	li $v0, 5		#lay gtri i
	syscall
	sll $t3, $t1, 2        
	add $t4, $t2, $t3      
	sw $v0, 0($t4)

	addi $t1, $t1, 1       
	blt $t1, $t0, nhap_phan_tu
	
	li $v0, 4
	la $a0, nhap_i_1
	syscall

	li $v0, 5
	syscall
	move $s0, $v0		# $s0 = i
	
	li $v0, 4
	la $a0, nhap_j
	syscall

	li $v0, 5
	syscall
	move $s1, $v0		# $s1 = j
	
	la $t0, array
	blt $s0, $s1, TRUE
	
	sll $t1, $s0, 2          
	add $t1, $t0, $t1       
	sw $s1, 0($t1)       
	j END                

TRUE:
	sll $t1, $s0, 2          
	add $t1, $t0, $t1         
	sw $s0, 0($t1)

END:
	li $v0, 10
	syscall