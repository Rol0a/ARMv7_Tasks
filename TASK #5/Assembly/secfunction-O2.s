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
	.global	linkedlist
	.syntax unified
	.thumb
	.thumb_func
	.type	linkedlist, %function
linkedlist:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	cbz	r0, .L4
	movs	r0, #0
.L3:
	ldrd	r2, r3, [r3]
	add	r0, r0, r2
	cmp	r3, #0
	bne	.L3
	bx	lr
.L4:
	bx	lr
	.size	linkedlist, .-linkedlist
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
