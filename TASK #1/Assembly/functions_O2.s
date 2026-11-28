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
	.file	"functions.c"
	.text
	.align	1
	.p2align 2,,3
	.global	add
	.syntax unified
	.thumb
	.thumb_func
	.type	add, %function
add:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r0, r0, r1
	bx	lr
	.size	add, .-add
	.align	1
	.p2align 2,,3
	.global	multiply
	.syntax unified
	.thumb
	.thumb_func
	.type	multiply, %function
multiply:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mul	r0, r1, r0
	bx	lr
	.size	multiply, .-multiply
	.align	1
	.p2align 2,,3
	.global	count_initialized
	.syntax unified
	.thumb
	.thumb_func
	.type	count_initialized, %function
count_initialized:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L5
	ldr	r0, [r3]
	adds	r0, r0, #1
	str	r0, [r3]
	bx	lr
.L6:
	.align	2
.L5:
	.word	.LANCHOR0
	.size	count_initialized, .-count_initialized
	.align	1
	.p2align 2,,3
	.global	count_uninitialized
	.syntax unified
	.thumb
	.thumb_func
	.type	count_uninitialized, %function
count_uninitialized:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L8
	ldr	r0, [r3]
	adds	r0, r0, #1
	str	r0, [r3]
	bx	lr
.L9:
	.align	2
.L8:
	.word	.LANCHOR1
	.size	count_uninitialized, .-count_uninitialized
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	counter.1, %object
	.size	counter.1, 4
counter.1:
	.word	10
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	counter.0, %object
	.size	counter.0, 4
counter.0:
	.space	4
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
