.data 
	array: .space 4000 #max 1000 ptu
	nhap_n: .asciiz "Nhap so luong phan tu cua mang: "
	nhap_i: .asciiz "Nhap phan tu thu "
	max: .asciiz "Gia tri lon nhat cua mang la: "
	min: .asciiz "Gia nhi nho nhat cua mang la: "
	sum: .ascizz "Tong gia tri cac phan tu trong mang la: "
	nhap_chi_so: .asciiz "Nhap vao chi so phan tu ban muon in: "
	xuat: .asciiz "Phan tu tuong ung: "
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

	li $t1, 0              # i = 0
	move $t3, $zero        # $t3 = sum
	lw $t4, 0($t2)         # $t4 = max
	move $t5, $t4          # $t5 = min
LOOP1:	#max min sum
	lw $t6, 0($t2)         # $t6 = A[i]
	add $t3, $t3, $t6      # sum = sum + t6

	bge $t6, $t4, max_new  #so sanh
	j check_min
max_new:
	move $t4, $t6          # max moi
check_min:
	ble $t6, $t5, min_new
	j LOOP2
min_new:
	move $t5, $t6         # min = array[i]

LOOP2:
	addi $t1, $t1, 1       # i++
	addi $t2, $t2, 4       # A[i+1]
	blt $t1, $t0, LOOP1

	li $v0, 4
	la $a0, max		#in max
	syscall
	li $v0, 1
	move $a0, $t4
	syscall
	li $v0, 4
	la $a0, endl
	syscall

	li $v0, 4
	la $a0, min		#in min
	syscall
	li $v0, 1
	move $a0, $t5
	syscall
	li $v0, 4
	la $a0, endl
	syscall

	li $v0, 4
	la $a0, sum		#in sum
	syscall
	li $v0, 1
	move $a0, $t3
	syscall
	li $v0, 4
	la $a0, endl
	syscall

	li $v0, 4
	la $a0, nhap_chi_so
	syscall

	li $v0, 5
	syscall
	move $t1, $v0          
	sll $t1, $t1, 2        
	la $t2, array
	add $t2, $t2, $t1      
	lw $t3, 0($t2)         

	li $v0, 4
	la $a0, xuat
	syscall
	li $v0, 1
	move $a0, $t3
	syscall
	li $v0, 4
	la $a0, endl
	syscall

	li $v0, 10
	syscall
