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
	.global	somereason
	.syntax unified
	.thumb
	.thumb_func
	.type	somereason, %function
somereason:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0]	@ zero_extendqisi2
	subs	r3, r3, #48
	uxtb	r3, r3
	cmp	r3, #9
	mov	r1, r0
	mov	r0, #0
	bhi	.L4
.L3:
	ldrb	r2, [r1, #1]!	@ zero_extendqisi2
	add	r0, r0, r0, lsl #2
	subs	r2, r2, #48
	add	r0, r3, r0, lsl #1
	uxtb	r3, r2
	cmp	r3, #9
	bls	.L3
	bx	lr
.L4:
	bx	lr
	.size	somereason, .-somereason
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
