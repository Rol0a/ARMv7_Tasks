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
	.file	"Task2.c"
	.text
	.align	1
	.p2align 2,,3
	.global	negcount
	.syntax unified
	.thumb
	.thumb_func
	.type	negcount, %function
negcount:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	add	r1, r0, r1, lsl #2
	cmp	r3, r1
	mov	r0, #0
	bcs	.L5
.L4:
	ldr	r2, [r3], #4
	cmp	r2, #0
	it	lt
	addlt	r0, r0, #1
	cmp	r1, r3
	bhi	.L4
	bx	lr
.L5:
	bx	lr
	.size	negcount, .-negcount
	.align	1
	.p2align 2,,3
	.global	plus1
	.syntax unified
	.thumb
	.thumb_func
	.type	plus1, %function
plus1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	adder2
	adds	r0, r0, #1
	pop	{r3, pc}
	.size	plus1, .-plus1
	.align	1
	.p2align 2,,3
	.global	sixargum
	.syntax unified
	.thumb
	.thumb_func
	.type	sixargum, %function
sixargum:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r0, r0, r1
	add	r0, r0, r2
	ldr	r1, [sp]
	ldr	r2, [sp, #4]
	add	r0, r0, r3
	add	r0, r0, r1
	add	r0, r0, r2
	bx	lr
	.size	sixargum, .-sixargum
	.align	1
	.p2align 2,,3
	.global	recfact
	.syntax unified
	.thumb
	.thumb_func
	.type	recfact, %function
recfact:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	bls	.L21
	push	{lr}
	mov	ip, #0
	mov	r3, r0
	mov	r1, ip
	movs	r0, #1
.L14:
	mul	r2, r0, ip
	adds	lr, r3, #-1
	mla	r2, r3, r1, r2
	umull	r0, r1, r0, r3
	mov	r3, lr
	sbc	ip, ip, #0
	cmp	r3, #1
	add	r1, r1, r2
	bne	.L14
	ldr	pc, [sp], #4
.L21:
	movs	r0, #1
	movs	r1, #0
	bx	lr
	.size	recfact, .-recfact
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
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
