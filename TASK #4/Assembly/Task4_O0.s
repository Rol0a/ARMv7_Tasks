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
	.file	"Task4.c"
	.text
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	statichelp, %function
statichelp:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	sub	sp, sp, #12
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r2, [r7, #4]
	mov	r3, r2
	lsls	r3, r3, #1
	add	r3, r3, r2
	mov	r0, r3
	adds	r7, r7, #12
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	statichelp, .-statichelp
	.align	1
	.global	helpcall
	.syntax unified
	.thumb
	.thumb_func
	.type	helpcall, %function
helpcall:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	sub	sp, sp, #8
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r0, [r7, #4]
	bl	statichelp
	mov	r3, r0
	mov	r0, r3
	bl	outside
	mov	r3, r0
	mov	r0, r3
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.size	helpcall, .-helpcall
	.align	1
	.global	loopvolatile
	.syntax unified
	.thumb
	.thumb_func
	.type	loopvolatile, %function
loopvolatile:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	add	r7, sp, #0
	nop
.L6:
	ldr	r3, .L7
	ldr	r3, [r3]
	and	r3, r3, #1
	cmp	r3, #0
	beq	.L6
	nop
	nop
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
.L8:
	.align	2
.L7:
	.word	1073745920
	.size	loopvolatile, .-loopvolatile
	.align	1
	.global	loopplain
	.syntax unified
	.thumb
	.thumb_func
	.type	loopplain, %function
loopplain:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	add	r7, sp, #0
	nop
.L10:
	ldr	r3, .L11
	ldr	r3, [r3]
	and	r3, r3, #1
	cmp	r3, #0
	beq	.L10
	nop
	nop
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
.L12:
	.align	2
.L11:
	.word	1073745920
	.size	loopplain, .-loopplain
	.global	flag
	.bss
	.align	2
	.type	flag, %object
	.size	flag, 4
flag:
	.space	4
	.global	vflag
	.align	2
	.type	vflag, %object
	.size	vflag, 4
vflag:
	.space	4
	.text
	.align	1
	.global	flaghandler
	.syntax unified
	.thumb
	.thumb_func
	.type	flaghandler, %function
flaghandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	add	r7, sp, #0
	ldr	r3, .L14
	movs	r2, #1
	str	r2, [r3]
	ldr	r3, .L14+4
	movs	r2, #1
	str	r2, [r3]
	nop
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
.L15:
	.align	2
.L14:
	.word	flag
	.word	vflag
	.size	flaghandler, .-flaghandler
	.align	1
	.global	waitflag
	.syntax unified
	.thumb
	.thumb_func
	.type	waitflag, %function
waitflag:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	add	r7, sp, #0
	nop
.L17:
	ldr	r3, .L18
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L17
	nop
	nop
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
.L19:
	.align	2
.L18:
	.word	flag
	.size	waitflag, .-waitflag
	.align	1
	.global	waitvflag
	.syntax unified
	.thumb
	.thumb_func
	.type	waitvflag, %function
waitvflag:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	add	r7, sp, #0
	nop
.L21:
	ldr	r3, .L22
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L21
	nop
	nop
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
.L23:
	.align	2
.L22:
	.word	vflag
	.size	waitvflag, .-waitvflag
	.align	1
	.global	funct3
	.syntax unified
	.thumb
	.thumb_func
	.type	funct3, %function
funct3:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	sub	sp, sp, #12
	add	r7, sp, #0
	str	r0, [r7, #4]
	movs	r3, #1
	mov	r0, r3
	adds	r7, r7, #12
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	funct3, .-funct3
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
