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
	.file	"Task1.c"
	.text
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r1, #6
	movs	r0, #2
	bl	add
	mov	r4, r0
	bl	count_initialized
	mov	r1, r0
	mov	r5, r0
	mov	r0, r4
	bl	multiply
	bl	count_uninitialized
	ldr	r3, .L4
	ldr	r2, .L4+4
	ldr	r3, [r3]
	adds	r0, r4, r5
	str	r0, [r2]
	ldrb	r3, [r3]	@ zero_extendqisi2
	add	r0, r0, r3
	pop	{r3, r4, r5, pc}
.L5:
	.align	2
.L4:
	.word	.LANCHOR1
	.word	.LANCHOR0
	.size	main, .-main
	.global	message
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"Testing\000"
	.global	values
	.global	global_uninitialized
	.global	global_initialized
	.section	.rodata
	.align	2
	.type	values, %object
	.size	values, 16
values:
	.word	2
	.word	4
	.word	6
	.word	8
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	message, %object
	.size	message, 4
message:
	.word	.LC0
	.type	global_initialized, %object
	.size	global_initialized, 4
global_initialized:
	.word	4
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	global_uninitialized, %object
	.size	global_uninitialized, 4
global_uninitialized:
	.space	4
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
