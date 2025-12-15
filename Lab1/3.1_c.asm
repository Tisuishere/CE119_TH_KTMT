.data
    input_buffer: .space 100     

.text
__start:
    li $v0, 8              
    la $a0, input_buffer         
    li $a1, 100            
    syscall

    li $v0, 4              
    la $a0, input_buffer        
    syscall

    li $v0, 10         
    syscall
