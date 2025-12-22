.data 
	NHAP_i: .asciiz "Nhap i: "
	NHAP_j: .asciiz "\nNhap j: "
	XUAT_f: .asciiz "\nf: "
.text
main:
	li $t0, 5
	li $t1, 2
	
	li $v0, 4
	la $a0, NHAP_i
	syscall
	
	li $v0, 5
	syscall
	move $s0, $v0
	
	li $v0, 4
	la $a0, NHAP_j
	syscall
	
	li $v0, 5
	syscall
	move $s1, $v0
	
	bne $s0, $s1, DUNG
	add $s2, $t0, $t1
	j NEXT
	DUNG: sub $s2, $t0, $t1
NEXT: 
	
	li $v0, 4
	la $a0, XUAT_f
	syscall
	
	li $v0, 1                
    	move $a0, $s2         
   	syscall