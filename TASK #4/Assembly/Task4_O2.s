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
	.file	"Task4.c"
	.text
	.align	1
	.p2align 2,,3
	.global	helpcall
	.syntax unified
	.thumb
	.thumb_func
	.type	helpcall, %function
helpcall:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r0, r0, r0, lsl #1
	b	outside
	.size	helpcall, .-helpcall
	.align	1
	.p2align 2,,3
	.global	loopvolatile
	.syntax unified
	.thumb
	.thumb_func
	.type	loopvolatile, %function
loopvolatile:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L7
.L4:
	ldr	r3, [r2]
	lsls	r3, r3, #31
	bpl	.L4
	bx	lr
.L8:
	.align	2
.L7:
	.word	1073745920
	.size	loopvolatile, .-loopvolatile
	.align	1
	.p2align 2,,3
	.global	loopplain
	.syntax unified
	.thumb
	.thumb_func
	.type	loopplain, %function
loopplain:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L12
	ldr	r3, [r3]
	lsls	r3, r3, #31
	bmi	.L9
.L11:
	b	.L11
.L9:
	bx	lr
.L13:
	.align	2
.L12:
	.word	1073745920
	.size	loopplain, .-loopplain
	.align	1
	.p2align 2,,3
	.global	flaghandler
	.syntax unified
	.thumb
	.thumb_func
	.type	flaghandler, %function
flaghandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L15
	movs	r2, #1
	str	r2, [r3]
	str	r2, [r3, #4]
	bx	lr
.L16:
	.align	2
.L15:
	.word	.LANCHOR0
	.size	flaghandler, .-flaghandler
	.align	1
	.p2align 2,,3
	.global	waitflag
	.syntax unified
	.thumb
	.thumb_func
	.type	waitflag, %function
waitflag:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L20
	ldr	r3, [r3]
	cbnz	r3, .L17
.L19:
	b	.L19
.L17:
	bx	lr
.L21:
	.align	2
.L20:
	.word	.LANCHOR0
	.size	waitflag, .-waitflag
	.align	1
	.p2align 2,,3
	.global	waitvflag
	.syntax unified
	.thumb
	.thumb_func
	.type	waitvflag, %function
waitvflag:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L26
.L23:
	ldr	r3, [r2, #4]
	cmp	r3, #0
	beq	.L23
	bx	lr
.L27:
	.align	2
.L26:
	.word	.LANCHOR0
	.size	waitvflag, .-waitvflag
	.align	1
	.p2align 2,,3
	.global	funct3
	.syntax unified
	.thumb
	.thumb_func
	.type	funct3, %function
funct3:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #1
	bx	lr
	.size	funct3, .-funct3
	.global	vflag
	.global	flag
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	flag, %object
	.size	flag, 4
flag:
	.space	4
	.type	vflag, %object
	.size	vflag, 4
vflag:
	.space	4
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
