	.file	"SumaVectores.c"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"Faltan n\302\272 componentes del vector"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"Tama\303\261o Vectores:%u (%lu B)\n"
	.section	.rodata.str1.8
	.align 8
.LC2:
	.string	"No hay suficiente espacio para los vectores "
	.align 8
.LC5:
	.string	"Tiempo:%11.9f\t / Tama\303\261o Vectores:%u\n"
	.align 8
.LC6:
	.string	"/ V1[%d]+V2[%d]=V3[%d](%8.6f+%8.6f=%8.6f) /\n"
	.align 8
.LC7:
	.string	"Tiempo:%11.9f\t / Tama\303\261o Vectores:%u\t/ V1[0]+V2[0]=V3[0](%8.6f+%8.6f=%8.6f) / / V1[%d]+V2[%d]=V3[%d](%8.6f+%8.6f=%8.6f) /\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB39:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	cmpl	$1, %edi
	jle	.L26
	movq	8(%rsi), %rdi
	movl	$10, %edx
	xorl	%esi, %esi
	call	strtol@PLT
	movl	$4, %ecx
	movl	$2, %edi
	leaq	.LC1(%rip), %rsi
	movq	%rax, %rbp
	movl	%eax, %edx
	movl	%eax, 8(%rsp)
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	%ebp, %r13d
	leaq	0(,%r13,8), %rbx
	movq	%rbx, %rdi
	call	malloc@PLT
	movq	%rbx, %rdi
	movq	%rax, %r14
	call	malloc@PLT
	movq	%rbx, %rdi
	movq	%rax, %r15
	call	malloc@PLT
	movq	%rax, %rbx
	testq	%r14, %r14
	je	.L3
	testq	%r15, %r15
	je	.L3
	testl	%ebp, %ebp
	je	.L27
	pxor	%xmm1, %xmm1
	movsd	.LC3(%rip), %xmm3
	leal	-1(%rbp), %r12d
	xorl	%eax, %eax
	cvtsi2sdq	%r13, %xmm1
	movl	%r12d, 12(%rsp)
	mulsd	%xmm3, %xmm1
	.p2align 4,,10
	.p2align 3
.L8:
	pxor	%xmm0, %xmm0
	movapd	%xmm1, %xmm2
	cvtsi2sdl	%eax, %xmm0
	mulsd	%xmm3, %xmm0
	addsd	%xmm0, %xmm2
	movsd	%xmm2, (%r14,%rax,8)
	movapd	%xmm1, %xmm2
	subsd	%xmm0, %xmm2
	movsd	%xmm2, (%r15,%rax,8)
	addq	$1, %rax
	cmpq	%r13, %rax
	jne	.L8
	leaq	16(%rsp), %rsi
	xorl	%edi, %edi
	call	clock_gettime@PLT
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L11:
	movsd	(%r14,%rax,8), %xmm0
	addsd	(%r15,%rax,8), %xmm0
	movq	%rax, %rcx
	movsd	%xmm0, (%rbx,%rax,8)
	addq	$1, %rax
	cmpq	%r12, %rcx
	jne	.L11
	leaq	32(%rsp), %rsi
	xorl	%edi, %edi
	call	clock_gettime@PLT
	movq	40(%rsp), %rax
	pxor	%xmm0, %xmm0
	subq	24(%rsp), %rax
	cvtsi2sdq	%rax, %xmm0
	pxor	%xmm1, %xmm1
	movq	32(%rsp), %rax														9 * 10000000 / 0.036096215 * 10^6 =  242 MIPS
	subq	16(%rsp), %rax														3 * 10000000 / 0.036096215 * 10^6 = 250 MFLOPS
	cvtsi2sdq	%rax, %xmm1
	divsd	.LC4(%rip), %xmm0
	addsd	%xmm1, %xmm0
	cmpl	$9, %ebp
	jbe	.L28
	movl	12(%rsp), %ecx
	movsd	(%rbx), %xmm3
	movl	$2, %edi
	leaq	.LC7(%rip), %rsi
	movsd	(%rbx,%r12,8), %xmm6
	movsd	(%r15,%r12,8), %xmm5
	movl	$7, %eax
	movsd	(%r14,%r12,8), %xmm4
	movl	8(%rsp), %edx
	movl	%ecx, %r9d
	movl	%ecx, %r8d
	movsd	(%r15), %xmm2
	movsd	(%r14), %xmm1
	call	__printf_chk@PLT
.L14:
	movq	%r14, %rdi
	call	free@PLT
	movq	%r15, %rdi
	call	free@PLT
	movq	%rbx, %rdi
	call	free@PLT
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L29
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L28:
	.cfi_restore_state
	movl	8(%rsp), %edx
	movl	$2, %edi
	movl	$1, %eax
	xorl	%ebp, %ebp
	leaq	.LC5(%rip), %rsi
	leaq	.LC6(%rip), %r12
	call	__printf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L15:
	movsd	(%r14,%rbp,8), %xmm0
	movsd	(%rbx,%rbp,8), %xmm2
	movl	%ebp, %edx
	movl	%ebp, %r8d
	movsd	(%r15,%rbp,8), %xmm1
	movl	%ebp, %ecx
	movq	%r12, %rsi
	movl	$2, %edi
	movl	$3, %eax
	addq	$1, %rbp
	call	__printf_chk@PLT
	cmpq	%r13, %rbp
	jne	.L15
	jmp	.L14
.L27:
	leaq	16(%rsp), %rsi
	xorl	%edi, %edi
	call	clock_gettime@PLT
	leaq	32(%rsp), %rsi
	xorl	%edi, %edi
	call	clock_gettime@PLT
	movq	40(%rsp), %rax
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	subq	24(%rsp), %rax
	pxor	%xmm1, %xmm1
	movl	$2, %edi
	cvtsi2sdq	%rax, %xmm0
	movq	32(%rsp), %rax
	subq	16(%rsp), %rax
	divsd	.LC4(%rip), %xmm0
	cvtsi2sdq	%rax, %xmm1
	leaq	.LC5(%rip), %rsi
	movl	$1, %eax
	addsd	%xmm1, %xmm0
	call	__printf_chk@PLT
	jmp	.L14
.L29:
	call	__stack_chk_fail@PLT
.L3:
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
	movl	$-2, %edi
	call	exit@PLT
.L26:
	leaq	.LC0(%rip), %rdi
	call	puts@PLT
	orl	$-1, %edi
	call	exit@PLT
	.cfi_endproc
.LFE39:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC4:
	.long	0
	.long	1104006501
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
