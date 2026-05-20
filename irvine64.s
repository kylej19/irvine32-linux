# irvine64.s
# implemented by kyle johnson

# ===================================
# Linux x86_64 Syscalls
# ===================================

	.equ SYS_READ,0x0
	.equ SYS_WRITE,0x1
	.equ SYS_OPEN,0x2
	.equ SYS_CLOSE,0x3
	.equ SYS_EXIT,0x3c


# ===================================
# File Descriptor Constants
# ===================================

	.equ STDIN,0x0
	.equ STDOUT,0x1
	.equ STDERR,0x2

.section .data

_newline:	
	.byte 0x0a

.section .text

# write_nl - writes a newline to stdout
	.globl write_nl
write_nl:	
	movq $SYS_WRITE,%rax
	movq $STDOUT,%rdi
	leaq _newline(%rip),%rsi
	movq $0x1,%rdx
	syscall
	ret

# write_char - writes a single char to stdout
# rdi = char passed as input
	.globl write_char
write_char:
	pushq %rdi
	movq $SYS_WRITE,%rax
	movq $STDOUT,%rdi
	leaq (%rsp),%rsi
	movq $0x1,%rdx
	syscall
	popq %rdi
	ret

# read_char - reads a single character from stdin
# returns char in rax
	.globl read_char
read_char:
	subq $0x1,%rsp
	movq $SYS_READ,%rax
	movq $STDIN,%rdi
	leaq (%rsp),%rsi
	movq $0x1,%rdx
	syscall
	movzbq (%rsp),%rax
	addq $0x1,%rsp
	ret

# write_dec - writes a 64-bit decimal to stdout
# rdi = integer passed as input
	.globl write_dec
write_dec:
	movq %rdi,%rax
	movq $0xa,%rcx			# divide our number by 10 (decimal)
	xorq %r8,%r8			# use r8 as counter
loop_wr:
	xorq %rdx,%rdx			# edx will hold the remainder
	divq %rcx				# eax / ecx
	addb $0x30,%dl			# ascii codes for numbers are 0x30 + num
	decq %rsp
	movb %dl,(%rsp)
	incq %r8				# increase the counter
	testq %rax,%rax			# set the flags based on our dividend
	jnz loop_wr
	
	movq $SYS_WRITE,%rax	
	movq $STDOUT,%rdi
	leaq (%rsp),%rsi
	movq %r8,%rdx
	syscall

	addq %r8,%rsp	
	ret

