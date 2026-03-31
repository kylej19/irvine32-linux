# irvine32.S
# linux i386 syscall numbers
# /usr/include/asm/unistd_32.h
#include <asm/unistd_32.h>
	
.extern stdout

	.section .data
_crlf:
	.byte 0xD,0xA
_fmt_dec:
	.asciz "%u"
_fmt_int:
	.asciz "%d"
_fmt_hex:
	.asciz "%08x"
	
	.section .text

#----------------------------
# Crlf - no inputs, no return
#----------------------------	

	.globl Crlf
Crlf:
	pushl %ebp
	movl %esp,%ebp
	pushl %ebx

	movl $__NR_write,%eax
	movl $0x1,%ebx
	movl $_crlf,%ecx
	movl $0x2,%edx

	int $0x80

	popl %ebx
	movl %ebp,%esp
	popl %ebp

	ret


#----------------------------
# WriteChar - pushl char, no return
#----------------------------	

	.globl WriteChar
WriteChar:
	pushl %ebp
	movl %esp,%ebp
	pushl %ebx

	movl $__NR_write,%eax
	movl $0x1,%ebx
	leal 8(%ebp),%ecx
	movl $0x1,%edx

	int $0x80

	popl %ebx
	movl %ebp,%esp
	popl %ebp

	ret


#----------------------------
# WriteString - pushl ptr, no return
# EDX = null-terminated string
#----------------------------	

	.globl WriteString
WriteString:
	pushl %ebp
	movl %esp,%ebp
	pushl %ebx
	pushl %esi

	movl 8(%ebp),%esi

	pushl %esi
	call strlen
	addl $0x4,%esp

	movl %eax,%edx
	movl $0x1,%ebx
	movl %esi,%ecx
	movl $__NR_write,%eax

	int $0x80

	popl %esi
	popl %ebx
	movl %ebp,%esp
	popl %ebp

	ret


#----------------------------
# ReadInt - no input, returns EAX
#----------------------------	

	.globl ReadInt
ReadInt:
	pushl %ebp
	movl %esp,%ebp
	pushl %ebx
	pushl %esi

	subl $0xC,%esp

	movl $__NR_read,%eax
	movl $0,%ebx
	leal -12(%ebp),%ecx
	movl $0xB,%edx

	int $0x80

	leal -12(%ebp),%esi
	movl %eax,%edx

	pushl $0xA
	pushl $0
	pushl %esi
	call strtol
	addl $0xC,%esp

	popl %esi
	popl %ebx
	movl %ebp,%esp
	popl %ebp

	ret


#----------------------------
# WriteDec - pushl unsigned long, no return
#----------------------------	

	.globl WriteDec
WriteDec:
	pushl %ebp
	movl %esp,%ebp
	pushl %ebx

	pushl 8(%ebp)
	pushl $_fmt_dec
	call printf
	addl $0x8,%esp

	movl stdout,%eax
	pushl %eax
	call fflush
	addl $0x4,%esp

	popl %ebx
	movl %ebp,%esp
	popl %ebp

	ret
