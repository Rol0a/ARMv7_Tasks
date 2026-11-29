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
	.eabi_attribute 30, 6
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"Task2.c"
	.text
	.global	nums
	.data
	.align	2
	.type	nums, %object
	.size	nums, 20
nums:
	.word	20
	.word	12
	.word	0
	.word	-5
	.word	-10
	.text
	.align	1
	.global	negcount
	.syntax unified
	.thumb
	.thumb_func
	.type	negcount, %function
negcount:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	sub	sp, sp, #20
	add	r7, sp, #0
	str	r0, [r7, #4]
	str	r1, [r7]
	movs	r3, #0
	str	r3, [r7, #12]
	ldr	r3, [r7]
	lsls	r3, r3, #2
	ldr	r2, [r7, #4]
	add	r3, r3, r2
	str	r3, [r7, #8]
	b	.L2
.L4:
	ldr	r3, [r7, #4]
	ldr	r3, [r3]
	cmp	r3, #0
	bge	.L3
	ldr	r3, [r7, #12]
	adds	r3, r3, #1
	str	r3, [r7, #12]
.L3:
	ldr	r3, [r7, #4]
	adds	r3, r3, #4
	str	r3, [r7, #4]
.L2:
	ldr	r2, [r7, #4]
	ldr	r3, [r7, #8]
	cmp	r2, r3
	bcc	.L4
	ldr	r3, [r7, #12]
	mov	r0, r3
	adds	r7, r7, #20
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	negcount, .-negcount
	.align	1
	.global	plus1
	.syntax unified
	.thumb
	.thumb_func
	.type	plus1, %function
plus1:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	sub	sp, sp, #8
	add	r7, sp, #0
	str	r0, [r7, #4]
	str	r1, [r7]
	ldr	r1, [r7]
	ldr	r0, [r7, #4]
	bl	adder2
	mov	r3, r0
	adds	r3, r3, #1
	mov	r0, r3
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.size	plus1, .-plus1
	.align	1
	.global	sixargum
	.syntax unified
	.thumb
	.thumb_func
	.type	sixargum, %function
sixargum:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	sub	sp, sp, #20
	add	r7, sp, #0
	str	r0, [r7, #12]
	str	r1, [r7, #8]
	str	r2, [r7, #4]
	str	r3, [r7]
	ldr	r2, [r7, #12]
	ldr	r3, [r7, #8]
	add	r2, r2, r3
	ldr	r3, [r7, #4]
	add	r2, r2, r3
	ldr	r3, [r7]
	add	r2, r2, r3
	ldr	r3, [r7, #24]
	add	r2, r2, r3
	ldr	r3, [r7, #28]
	add	r3, r3, r2
	mov	r0, r3
	adds	r7, r7, #20
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	sixargum, .-sixargum
	.align	1
	.global	recfact
	.syntax unified
	.thumb
	.thumb_func
	.type	recfact, %function
recfact:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r7, r8, r9, lr}
	sub	sp, sp, #8
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r3, [r7, #4]
	cmp	r3, #1
	bhi	.L11
	mov	r4, #1
	mov	r5, #0
	b	.L12
.L11:
	ldr	r3, [r7, #4]
	movs	r2, #0
	mov	r8, r3
	mov	r9, r2
	ldr	r3, [r7, #4]
	subs	r3, r3, #1
	mov	r0, r3
	bl	recfact
	mov	r2, r0
	mov	r3, r1
	mul	r0, r2, r9
	mul	r1, r8, r3
	add	r1, r1, r0
	umull	r4, r5, r8, r2
	adds	r3, r1, r5
	mov	r5, r3
.L12:
	mov	r2, r4
	mov	r3, r5
	mov	r0, r2
	mov	r1, r3
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r7, r8, r9, pc}
	.size	recfact, .-recfact
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
