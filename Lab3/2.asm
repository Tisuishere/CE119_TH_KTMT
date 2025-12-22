.data
	array1: .word 5, 6, 7, 8, 1, 2, 3, 9, 10, 4
	size1: .word 10
	array2: .byte 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
	size2: .word 16
	array3: .space 8
	size3: .word 8

	input1: .asciiz "Phan tu cua array1: "
	input2: .asciiz "Phan tu cua array2: "
	nhap_mang: .asciiz "Nhap mang ban muon lay phan tu: "
	nhap_chi_so: .asciiz "Nhap vao chi so phan tu: "
	xuat: .asciiz "Phan tu tuong ung: "
	endl: .asciiz "\n"
	khoang_cach: .asciiz " "
.text
main:
#a
	li $v0, 4
	la $a0, input1
	syscall

	la $t0, array1 #t0 chua array1
	lw $t1, size1 #10 phan tu
	li $t2, 0
LOOP1:
	sll $t3, $t2, 2
	add $t4, $t0, $t3

	lw $a0, 0($t4)
	li $v0, 1
	syscall

	addi $t2, $t2, 1
	
	li $v0, 4
	la $a0, khoang_cach
	syscall
	
	blt $t2, $t1, LOOP1 # du 10 ptu?

	li $v0, 4
	la $a0, endl
	syscall

	li $v0, 4
	la $a0, input2
	syscall

	la $t0, array2 #t0 chua array2
	lw $t1, size2 #16 phan tu
	li $t2, 0
LOOP2:
	add $t3, $t0, $t2
	lb $a0, 0($t3)
	li $v0, 1
	syscall

	addi $t2, $t2, 1
	
	li $v0, 4
	la $a0, khoang_cach
	syscall

	blt $t2, $t1, LOOP2 #du 8 ptu

	li $v0, 4
	la $a0, endl
	syscall
#b
	la $t0, array2
	la $t1, array3
	lw $t3, size2
	li $t4, 0
	lw $s4, size3

LOOP3:
	sub $t5, $t3, $t4 #size2-i
	addi $t5, $t5, -1 #size2-1-i
	add $t6, $t5, $t0
	lb $t7, 0($t6)

	add $s0, $t4, $t1
	add $s1, $t0, $t4
	lb $s2, 0($s1)
	add $s3, $s2, $t7

	sb $s3, 0($s0)
	addi $t4, $t4, 1
	blt $t4, $s4, LOOP3
#c
	li $v0, 4
	la $a0, nhap_mang
	syscall

	li $v0, 5
	syscall
	move $t0, $v0
	beq $t0, 1, Array1
	beq $t0, 2, Array2
	beq $t0, 3, Array3
Array1:
	li $v0, 4
	la $a0, nhap_chi_so
	syscall
	li $v0, 5
	syscall
	move $t1, $v0
	
	la $t2, array1
	sll $t1, $t1, 2
	add $t3, $t2, $t1
	lw $a0, 0($t3)
	li $v0, 1
	syscall
	j ket_thuc
Array2:
	li $v0, 4
	la $a0, nhap_chi_so
	syscall
	li $v0, 5
	syscall
	move $t1, $v0
	
	la $t2, array2
	add $t3, $t2, $t1
	lb $a0, 0($t3)
	li $v0, 1
	syscall
	j ket_thuc
Array3:
	li $v0, 4
	la $a0, nhap_chi_so
	syscall
	li $v0, 5
	syscall
	move $t1, $v0
	
	la $t2, array3
	add $t3, $t2, $t1
	lb $a0, 0($t3)
	li $v0, 1
	syscall
	j ket_thuc

ket_thuc:
	li $v0, 10
	syscall
