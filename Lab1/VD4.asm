.data
string1: .asciiz "Print this.\n"
string2: .asciiz "Djt me may th lol Tu doi."
.text
main:
li $v0,4
la $a0,string1
syscall
la $a0,string2
syscall