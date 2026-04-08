# test.s

.section .data

.section .text

.globl main
main:	
	call read_char
	movq %rax,%rdi

	call write_char
	call write_nl
	ret
	
