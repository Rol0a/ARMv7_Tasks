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
	.global	count_sum
	.syntax unified
	.thumb
	.thumb_func
	.type	count_sum, %function
count_sum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	cbz	r0, .L4
	movs	r0, #0
.L3:
	subs	r2, r3, #1
	ands	r3, r3, r2
	add	r0, r0, #1
	bne	.L3
	bx	lr
.L4:
	bx	lr
	.size	count_sum, .-count_sum
	.global	x
	.data
	.align	2
	.type	x, %object
	.size	x, 4
x:
	.word	5
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
