# test.S
#include <asm/unistd_32.h>
	
	.section .data
msg1:
	.asciz "Enter a number: "
msg2:
	.asciz "You entered: "
msg3:
	.asciz "Enter string: "
buffer:
	.space 0x40
buf_size:
	.long 0x40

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

	pushl $msg3
	call WriteString
	addl $0x4,%esp

	pushl $buf_size
	pushl $buffer
	call ReadString
	addl $0x8,%esp
	call Crlf

	pushl $buffer
	call WriteString
	addl $0x4,%esp
	call Crlf

	pushl $0
	call exit
	addl $0x4,%esp

	movl %ebp,%esp
	popl %ebp
	ret
