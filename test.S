# test.S
#include <asm/unistd_32.h>
	
	.section .data
msg1:
	.asciz "Enter a number: "
msg2:
	.asciz "You entered: "

	.section .text
	.globl main
main:
	pushl %ebp
	movl %esp,%ebp

	pushl $msg1
	call WriteString
	addl $0x4,%esp

	call ReadInt

	pushl %eax
	call Crlf
	popl %eax

	pushl %eax
	call WriteDec
	addl $0x4,%esp

	call Crlf

	pushl $0
	call exit
	addl $0x4,%esp

	movl %ebp,%esp
	popl %ebp
	ret
