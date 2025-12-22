.data 
	a: .word 0
	b: .word 0
	c: .word 0
	d: .word 0
.text
#Load dia chi 
	la $s0, a
	la $s1, b
	la $s2, c
	la $s3, d
#Gan gia tri
	li $t0, 6
	sw $t0, 0($s0)	#a=6
	li $t0, 5
	sw $t0, 0($s1)	#b=5
#Cac phep tinh
	lw $t1, 0($s0)
	lw $t2, 0($s1)
	sub $t0, $t1, $t2
	sw $t0, 0($s2)	#c = a-b
	add $t0, $t1, $t2
	sw $t0, 0($s3)	#d = a+b