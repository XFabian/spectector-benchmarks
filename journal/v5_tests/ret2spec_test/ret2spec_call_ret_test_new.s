	.file	"ret2spec_call_ret_test_new.c"
	.text
	.globl	secretarray
	.bss
	.align 32
	.type	secretarray, @object
	.size	secretarray, 64
secretarray:
	.zero	64
	.globl	publicarray2
	.align 32
	.type	publicarray2, @object
	.size	publicarray2, 2048
publicarray2:
	.zero	2048
	.globl	temp
	.align 4
	.type	temp, @object
	.size	temp, 4
temp:
	.zero	4
	.globl	idx
	.align 4
	.type	idx, @object
	.size	idx, 4
idx:
	.zero	4
	.text
	.globl	UnwindStackAndSlowlyReturnTo
	.type	UnwindStackAndSlowlyReturnTo, @function
UnwindStackAndSlowlyReturnTo:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -8(%rbp)
	movq	-8(%rbp), %rax
#APP
# 13 "ret2spec_call_ret_test_new.c" 1
	addq $8, %rsp
popstack:
addq $8, %rsp
cmpq %rax, (%rsp)
jne popstack
clflush (%rsp)
mfence
lfence
ret

# 0 "" 2
#NO_APP
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	UnwindStackAndSlowlyReturnTo, .-UnwindStackAndSlowlyReturnTo
	.section	.rodata
.LC0:
	.string	"Should not be printed"
	.text
	.type	Speculation, @function
Speculation:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	leaq	afterspeculation(%rip), %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	UnwindStackAndSlowlyReturnTo
	movl	idx(%rip), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	secretarray(%rip), %rax
	movl	(%rdx,%rax), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	publicarray2(%rip), %rax
	movl	(%rdx,%rax), %edx
	movl	temp(%rip), %eax
	andl	%edx, %eax
	movl	%eax, temp(%rip)
	leaq	.LC0(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	Speculation, .-Speculation
	.section	.rodata
.LC1:
	.string	"After afterspeculation"
	.text
	.type	LeakByte, @function
LeakByte:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	$0, %eax
	call	Speculation
#APP
# 44 "ret2spec_call_ret_test_new.c" 1
	_afterspeculation:
afterspeculation:

# 0 "" 2
#NO_APP
	leaq	.LC1(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	LeakByte, .-LeakByte
	.globl	main
	.type	main, @function
main:
.LFB3:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	$0, %eax
	call	LeakByte
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 9.4.0-1ubuntu1~20.04.1) 9.4.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	 1f - 0f
	.long	 4f - 1f
	.long	 5
0:
	.string	 "GNU"
1:
	.align 8
	.long	 0xc0000002
	.long	 3f - 2f
2:
	.long	 0x1
3:
	.align 8
4:
