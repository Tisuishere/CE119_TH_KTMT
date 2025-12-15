.data
var1: .word 20  
var2: .word 10 
string1: .asciiz "Cac lenh co ban"

.text
__start:
    lw $t0, var1       
    lw $s0, var2
    addi $t0, $s0, 5
    sw $t0, var1
    lw $t1, var1        
         
    add $t1, $t0, $s0
    addu $t2, $t0, $s0 
    addiu $t3, $t0, 8  
    
    sub $t4, $t0, $s0
    subu $t5, $t0, $s0

    andi $t6, $t0, 8
    and $t6, $t0, $s0
    or $t7, $t0, $s0
    nor $s1, $t0, $s0 

    slt $s2, $t0, $s0
    slti $s3, $t0, 26  
    sltu $s4, $t0, $s0  
    sltiu $s5, $t0, -5

    li $v0, 4       
    la $a0, string1      
    syscall        

