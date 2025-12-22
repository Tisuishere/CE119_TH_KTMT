.data
	Input: .asciiz "Nhap ky tu(chi mot ky tu): "
	
	Input1: .asciiz "\nNhap so thu nhat: "
	Input2: .asciiz "Nhap so thu hai: "
	
	Output_so: .asciiz "\nLoai so"
	Output_chu_thuong: .asciiz "\nLoai chu thuong"
	Output_chu_hoa: .asciiz "\nLoai chu hoa"
	Output_inval: .asciiz "\nINVALID TYPE"
	
	Output_truoc: .asciiz "\nKy tu truoc: "
	Output_sau: .asciiz "\nKy tu sau: "
	Output_invaltype: .asciiz "INVALID TYPE"
	
	Output_max: .asciiz"So lon hon la: "
	Output_tong: .asciiz "\nTong hai so: "
	Output_hieu: .asciiz "\nHieu hai so: "
	Output_tich: .asciiz "\nTich hai so: "
	Output_thuong: .asciiz "\nThuong hai so: "
	
	Output_tran: .asciiz "\nKet qua phep nhan bi tran so"
	Output_chia_0: .asciiz "\nKhong the chia cho 0"
.text
main:
	li $v0, 4
	la $a0, Input
	syscall
	
	li $v0, 12
	syscall
	move $t0, $v0

#HCHECK SO
	li $t1, 47 #0+1
	li $t2, 58 #9+1
	
	bgt $t1, $t0, INVALTYPE
	bgt $t0, $t2, KTRA_CHU_HOA
	
	beq $t0, 47, In_sau_t1
	beq $t0, 48, In_truoc_0
	beq $t0, 57, In_sau_9
	beq $t0, 58, In_truoc_t2

	
	li $v0, 4
    	la $a0, Output_truoc
   	syscall
    	
    	subi $a0, $t0, 1 
    	li $v0, 11
    	syscall
    	
    	li $v0, 4
    	la $a0, Output_sau
   	syscall
    	
    	addi $a0, $t0, 1 
    	li $v0, 11
    	syscall
    	
	li $v0,4
	la $a0, Output_so
	syscall
	
	j Next
	
	In_truoc_0:
		li $v0, 4
    		la $a0, Output_truoc
   		syscall
   		
		li $v0, 4
    		la $a0, Output_invaltype
   		syscall
   		
		li $v0, 4
    		la $a0, Output_sau
   		syscall
    	
    		addi $a0, $t0, 1 
    		li $v0, 11
    		syscall

		li $v0,4
		la $a0, Output_so
		syscall		
    		
    		j Next

	In_sau_9:
		li $v0, 4
    		la $a0, Output_truoc
   		syscall
   		
   		subi $a0, $t0, 1 
    		li $v0, 11
    		syscall
		
		li $v0, 4
    		la $a0, Output_sau
   		syscall
   		
    		li $v0, 4
    		la $a0, Output_invaltype
   		syscall
		
		li $v0,4
		la $a0, Output_so
		syscall	
		
		j Next
	
KTRA_CHU_HOA:
	li $t1, 64 #A-1
	li $t2, 91 #Z+1
	
	bgt $t1, $t0, INVALTYPE
	bgt $t0, $t2, KTRA_CHU_THUONG
	
	beq $t0, 64, In_sau_t1
	beq $t0, 65, In_truoc_A
	beq $t0, 90, In_sau_Z
	beq $t0, 91, In_truoc_t2

	li $v0, 4
    	la $a0, Output_truoc
   	syscall
    	
    	subi $a0, $t0, 1 
    	li $v0, 11
    	syscall
    	
    	li $v0, 4
    	la $a0, Output_sau
   	syscall
    	
    	addi $a0, $t0, 1 
    	li $v0, 11
    	syscall
    	
	li $v0,4
	la $a0, Output_chu_hoa
	syscall
	
	j Next
		
	In_truoc_A:
		li $v0, 4
    		la $a0, Output_truoc
   		syscall
   		
		li $v0, 4
    		la $a0, Output_invaltype
   		syscall
   		
		li $v0, 4
    		la $a0, Output_sau
   		syscall
    	
    		addi $a0, $t0, 1 
    		li $v0, 11
    		syscall

		li $v0,4
		la $a0, Output_chu_hoa
		syscall
    		
    		j Next

	In_sau_Z:
		li $v0, 4
    		la $a0, Output_truoc
   		syscall
   		
   		subi $a0, $t0, 1 
    		li $v0, 11
    		syscall
		
		li $v0, 4
    		la $a0, Output_sau
   		syscall
   		
    		li $v0, 4
    		la $a0, Output_invaltype
   		syscall
		
		li $v0,4
		la $a0, Output_chu_hoa
		syscall		
		
		j Next

KTRA_CHU_THUONG:
	li $t1, 96 #a-1
	li $t2, 123 #z+1
	
	bgt $t1, $t0, INVALTYPE
	bgt $t0, $t2, INVALTYPE
	
	beq $t0, 96, In_sau_t1
	beq $t0, 97, In_truoc_a
	beq $t0, 122, In_sau_z
	beq $t0, 123, In_truoc_t2
	
	li $v0, 4
    	la $a0, Output_truoc
   	syscall
    	
    	subi $a0, $t0, 1 
    	li $v0, 11
    	syscall
    	
    	li $v0, 4
    	la $a0, Output_sau
   	syscall
    	
    	addi $a0, $t0, 1 
    	li $v0, 11
    	syscall
    	
	li $v0,4
	la $a0, Output_chu_thuong
	syscall
	
	j Next
	
	In_truoc_a:
		li $v0, 4
    		la $a0, Output_truoc
   		syscall
   		
		li $v0, 4
    		la $a0, Output_invaltype
   		syscall
   		
		li $v0, 4
    		la $a0, Output_sau
   		syscall
    	
    		addi $a0, $t0, 1 
    		li $v0, 11
    		syscall

		li $v0,4
		la $a0, Output_chu_thuong
		syscall	
    		
    		j Next

	In_sau_z:
		li $v0, 4
    		la $a0, Output_truoc
   		syscall
   		
   		subi $a0, $t0, 1 
    		li $v0, 11
    		syscall
		
   		
		li $v0, 4
    		la $a0, Output_sau
   		syscall
   		
    		li $v0, 4
    		la $a0, Output_invaltype
   		syscall
		
		li $v0,4
		la $a0, Output_chu_thuong
		syscall		
		
		j Next

	In_sau_t1:
		li $v0, 4
    		la $a0, Output_truoc
   		syscall
   		
		li $v0, 4
    		la $a0, Output_invaltype
   		syscall
   		
		li $v0, 4
    		la $a0, Output_sau
   		syscall
    	
    		addi $a0, $t0, 1 
    		li $v0, 11
    		syscall

		li $v0,4
		la $a0, Output_inval
		syscall		
    		
    		j Next
    				
	In_truoc_t2:
		li $v0, 4
    		la $a0, Output_truoc
   		syscall
   		
   		subi $a0, $t0, 1 
    		li $v0, 11
    		syscall

		li $v0, 4
    		la $a0, Output_sau
   		syscall   		
   		   		
   		li $v0, 4
    		la $a0, Output_invaltype
   		syscall
		
		li $v0,4
		la $a0, Output_inval
		syscall	
		
		j Next	

INVALTYPE: 
	li $v0, 4
    	la $a0, Output_truoc
   	syscall
		
	li $v0, 4
    	la $a0, Output_invaltype
   	syscall
   	
	li $v0, 4
    	la $a0, Output_sau
   	syscall
    	
    	li $v0, 4
    	la $a0, Output_invaltype
   	syscall
	
	li $v0,4
	la $a0, Output_inval
	syscall
	
	j Next

Next: 
	li $v0, 4
	la $a0, Input1
	syscall
	
	li $v0, 5
	syscall
	move $s0, $v0
	
	li $v0, 4
	la $a0, Input2
	syscall
	
	li $v0, 5
	syscall
	move $s1, $v0
	
	li $v0, 4
	la $a0, Output_max
	syscall
	
	bge $s0, $s1, Gan_max_s0
	move $a0, $s1
	j In_ra

Gan_max_s0:
	move $a0, $s0

In_ra:
	li $v0, 1
	syscall
	
	li $v0, 4
	la $a0, Output_tong
	syscall
	
	add $s2, $s0, $s1
	move $a0, $s2
	li $v0, 1
	syscall
	
	li $v0, 4
	la $a0, Output_hieu
	syscall
	
	sub $s2, $s0, $s1
	move $a0, $s2
	li $v0, 1
	syscall
	
	li $v0, 4
	la $a0, Output_tich
	syscall
	
	mult $s0, $s1
	mflo $s2
	mfhi $s3
	
	beq $s3, $zero, Khong_tran
	
	j Tran
	
Khong_tran:
	move $a0, $s2
	li $v0, 1
	syscall
	
	j Chia
Tran: 
	li $v0, 4
	la $a0, Output_tran
	syscall
	
	j Chia

Chia:
	li $v0, 4
	la $a0, Output_thuong
	syscall
	
	beq $s1, $zero, Chia_0
	
	div $s0, $s1
	mflo $s2
	move $a0, $s2
	li $v0, 1
	syscall
	
	j Out
Chia_0: 
	li $v0, 4
	la $a0, Output_chia_0
	syscall
	
	j Out
	
Out:
	li $v0, 10     
	syscall
