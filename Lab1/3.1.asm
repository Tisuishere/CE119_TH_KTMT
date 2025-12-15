.data
    string1: .asciiz "Chao ban! Ban la sinh vien nam thu may?\n" 
    string2: .asciiz "Hihi, minh la sinh vien nam thu 1 ^-^\n"  
    input_buffer: .space 100           
    nhap_chuoi: .asciiz "Nhap chuoi: " 
    xuat_chuoi: .asciiz "Chuoi ban vua nhap: "
    nhap_so: .asciiz "Nhap 2 so nguyen: "   
    cout_s: .asciiz "Tong cua hai so la: "  

.text
.globl main
main:
    li $v0, 4              
    la $a0, string1         
    syscall

    li $v0, 4               
    la $a0, string2         
    syscall

    li $v0, 4               
    la $a0, nhap_chuoi         
    syscall

    li $v0, 8             
    la $a0, input_buffer        
    li $a1, 100              
    syscall

    li $v0, 4               
    la $a0, xuat_chuoi          
    syscall

    li $v0, 4              
    la $a0, input_buffer          
    syscall

    li $v0, 4               
    la $a0, nhap_so         
    syscall

    li $v0, 5               
    syscall
    move $t0, $v0      

    li $v0, 5              
    syscall
    move $t1, $v0           

    add $t2, $t0, $t1       

    li $v0, 4             
    la $a0, cout_s         
    syscall

    li $v0, 1                
    move $a0, $t2         
    syscall

    li $v0, 10           
    syscall
