.data
	NHAP_n: .asciiz "Nhap N: "
	COUT_s: .asciiz "\nTong S: "
.text
main: 
	li $s0, 1	#i=1
	li $s2, 0 	#sum=0
	
	li $v0, 4
	la $a0, NHAP_n
	syscall
	
	li $v0, 5
	syscall
	move $s1, $v0

LOOP_SUM: 
		bgt $s0, $s1, EXIT #i>N thì EXIT
		add $s2, $s2, $s0
		addi $s0,$s0, 1
	j LOOP_SUM
EXIT:
	li $v0, 4
	la $a0, COUT_s
	syscall
	
	li $v0, 1                
    	move $a0, $s2         
   	syscall
	
	