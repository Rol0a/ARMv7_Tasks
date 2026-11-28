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
	.file	"Task1.c"
	.text
	.global	global_initialized
	.data
	.align	2
	.type	global_initialized, %object
	.size	global_initialized, 4
global_initialized:
	.word	4
	.global	global_uninitialized
	.bss
	.align	2
	.type	global_uninitialized, %object
	.size	global_uninitialized, 4
global_uninitialized:
	.space	4
	.global	values
	.section	.rodata
	.align	2
	.type	values, %object
	.size	values, 16
values:
	.word	2
	.word	4
	.word	6
	.word	8
	.global	message
	.align	2
.LC0:
	.ascii	"Testing\000"
	.data
	.align	2
	.type	message, %object
	.size	message, 4
message:
	.word	.LC0
	.text
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	sub	sp, sp, #24
	add	r7, sp, #0
	movs	r3, #2
	movs	r2, #6
	mov	r1, r2
	mov	r0, r3
	bl	add
	str	r0, [r7, #20]
	bl	count_initialized
	str	r0, [r7, #16]
	ldr	r1, [r7, #16]
	ldr	r0, [r7, #20]
	bl	multiply
	str	r0, [r7, #12]
	bl	count_uninitialized
	str	r0, [r7, #8]
	ldr	r2, [r7, #16]
	ldr	r3, [r7, #20]
	add	r3, r3, r2
	ldr	r2, .L3
	str	r3, [r2]
	ldr	r3, .L3+4
	ldr	r3, [r3]
	ldrb	r3, [r3]
	strb	r3, [r7, #7]
	ldrb	r2, [r7, #7]	@ zero_extendqisi2
	ldr	r3, .L3
	ldr	r3, [r3]
	add	r3, r3, r2
	mov	r0, r3
	adds	r7, r7, #24
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
.L4:
	.align	2
.L3:
	.word	global_uninitialized
	.word	message
	.size	main, .-main
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
