	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"Task5.c"
	.text
	.align	1
	.p2align 2,,3
	.global	strangemath
	.syntax unified
	.thumb
	.thumb_func
	.type	strangemath, %function
strangemath:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	cbz	r0, .L4
	ldr	r2, .L11
	push	{r4}
	ldr	r4, [r2]
	movs	r0, #0
.L3:
	umull	r1, r2, r4, r3
	mov	r1, r3
	lsrs	r3, r2, #3
	add	r2, r3, r3, lsl #2
	sub	r2, r1, r2, lsl #1
	cmp	r1, #9
	add	r0, r0, r2
	bhi	.L3
	ldr	r4, [sp], #4
	bx	lr
.L4:
	bx	lr
.L12:
	.align	2
.L11:
	.word	.LANCHOR0
	.size	strangemath, .-strangemath
	.global	word
	.global	x
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	word, %object
	.size	word, 4
word:
	.word	-858993459
	.type	x, %object
	.size	x, 4
x:
	.word	5
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
