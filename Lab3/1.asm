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

	la $t0, 0		#i
	lw $t1, size1		#10 phan tu
LOOP1:
	sll $t2, $t0, 2
	lw $a0, array1($t2)
	li $v0, 1
	syscall

	addi $t0, $t0, 1
	
	li $v0, 4
	la $a0, khoang_cach
	syscall
	
	blt $t0, $t1, LOOP1	# du 10 ptu?

	li $v0, 4
	la $a0, endl
	syscall

	li $v0, 4
	la $a0, input2
	syscall

	la $t0, 0		#i
	lw $t1, size2		#16 phan tu
LOOP2:
	lb $a0, array2($t0)
	li $v0, 1
	syscall

	addi $t0, $t0, 1
	
	li $v0, 4
	la $a0, khoang_cach
	syscall
	
	blt $t0, $t1, LOOP2	#du 8 ptu?

	li $v0, 4
	la $a0, endl
	syscall
#b
	lw $t0, size2
	lw $t1, size3
	li $t2, 0

LOOP3:
	sub $t3, $t0, $t2	#size2-i
	addi $t3, $t3, -1	#size2-1-i
	lb $t4, array2($t3)

	lb $t5, array2($t2)
	
	add $t6, $t5, $t4 
	
	sb $t6, array3($t2)
	addi $t2, $t2, 1
	blt $t2, $t1, LOOP3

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
	
	sll $t1, $t1, 2
	lw $a0, array1($t1)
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
	
	lb $a0, array2($t1)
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
	
	lb $a0, array3($t1)
	li $v0, 1
	syscall
	j ket_thuc

ket_thuc:
	li $v0, 10
	syscall
