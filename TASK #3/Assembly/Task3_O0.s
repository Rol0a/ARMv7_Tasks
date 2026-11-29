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
	.file	"Task3.c"
	.text
	.align	1
	.global	smallswitch
	.syntax unified
	.thumb
	.thumb_func
	.type	smallswitch, %function
smallswitch:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	sub	sp, sp, #8
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r3, [r7, #4]
	cmp	r3, #2
	beq	.L2
	ldr	r3, [r7, #4]
	cmp	r3, #2
	bgt	.L3
	ldr	r3, [r7, #4]
	cmp	r3, #0
	beq	.L4
	ldr	r3, [r7, #4]
	cmp	r3, #1
	beq	.L5
	b	.L3
.L4:
	ldr	r0, [r7, #4]
	bl	func0
	mov	r3, r0
	b	.L6
.L5:
	ldr	r0, [r7, #4]
	bl	func1
	mov	r3, r0
	b	.L6
.L2:
	ldr	r0, [r7, #4]
	bl	func2
	mov	r3, r0
	b	.L6
.L3:
	mov	r3, #-1
.L6:
	mov	r0, r3
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.size	smallswitch, .-smallswitch
	.align	1
	.global	bigswitch
	.syntax unified
	.thumb
	.thumb_func
	.type	bigswitch, %function
bigswitch:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	sub	sp, sp, #8
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r3, [r7, #4]
	cmp	r3, #7
	bhi	.L8
	adr	r2, .L10
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L10:
	.word	.L17+1
	.word	.L16+1
	.word	.L15+1
	.word	.L14+1
	.word	.L13+1
	.word	.L12+1
	.word	.L11+1
	.word	.L9+1
	.p2align 1
.L17:
	movs	r3, #10
	b	.L18
.L16:
	movs	r3, #25
	b	.L18
.L15:
	ldr	r0, [r7, #4]
	bl	func4
	mov	r3, r0
	b	.L18
.L14:
	movs	r3, #42
	b	.L18
.L13:
	movs	r3, #7
	b	.L18
.L12:
	ldr	r0, [r7, #4]
	bl	func3
	mov	r3, r0
	b	.L18
.L11:
	movs	r3, #64
	b	.L18
.L9:
	movs	r3, #18
	b	.L18
.L8:
	mov	r3, #-1
.L18:
	mov	r0, r3
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.size	bigswitch, .-bigswitch
	.align	1
	.global	sizepadded
	.syntax unified
	.thumb
	.thumb_func
	.type	sizepadded, %function
sizepadded:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	add	r7, sp, #0
	movs	r3, #16
	mov	r0, r3
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	sizepadded, .-sizepadded
	.align	1
	.global	sizereordered
	.syntax unified
	.thumb
	.thumb_func
	.type	sizereordered, %function
sizereordered:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	add	r7, sp, #0
	movs	r3, #12
	mov	r0, r3
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	sizereordered, .-sizereordered
	.align	1
	.global	sumpadded
	.syntax unified
	.thumb
	.thumb_func
	.type	sumpadded, %function
sumpadded:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	sub	sp, sp, #12
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r3, [r7, #4]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r2, r3
	ldr	r3, [r7, #4]
	ldr	r3, [r3, #4]
	add	r3, r3, r2
	ldr	r2, [r7, #4]
	ldrb	r2, [r2, #8]	@ zero_extendqisi2
	add	r3, r3, r2
	ldr	r2, [r7, #4]
	ldrh	r2, [r2, #10]
	add	r3, r3, r2
	ldr	r2, [r7, #4]
	ldrb	r2, [r2, #12]	@ zero_extendqisi2
	add	r3, r3, r2
	mov	r0, r3
	adds	r7, r7, #12
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	sumpadded, .-sumpadded
	.align	1
	.global	sumreordered
	.syntax unified
	.thumb
	.thumb_func
	.type	sumreordered, %function
sumreordered:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	sub	sp, sp, #12
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r3, [r7, #4]
	ldrb	r3, [r3, #6]	@ zero_extendqisi2
	mov	r2, r3
	ldr	r3, [r7, #4]
	ldr	r3, [r3]
	add	r3, r3, r2
	ldr	r2, [r7, #4]
	ldrb	r2, [r2, #7]	@ zero_extendqisi2
	add	r3, r3, r2
	ldr	r2, [r7, #4]
	ldrh	r2, [r2, #4]
	add	r3, r3, r2
	ldr	r2, [r7, #4]
	ldrb	r2, [r2, #8]	@ zero_extendqisi2
	add	r3, r3, r2
	mov	r0, r3
	adds	r7, r7, #12
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	sumreordered, .-sumreordered
	.align	1
	.global	extractfield
	.syntax unified
	.thumb
	.thumb_func
	.type	extractfield, %function
extractfield:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	sub	sp, sp, #12
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r3, [r7, #4]
	lsrs	r3, r3, #8
	and	r3, r3, #15
	mov	r0, r3
	adds	r7, r7, #12
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	extractfield, .-extractfield
	.align	1
	.global	insertfield
	.syntax unified
	.thumb
	.thumb_func
	.type	insertfield, %function
insertfield:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	sub	sp, sp, #12
	add	r7, sp, #0
	str	r0, [r7, #4]
	str	r1, [r7]
	ldr	r3, [r7, #4]
	bic	r2, r3, #3840
	ldr	r3, [r7]
	lsls	r3, r3, #8
	and	r3, r3, #3840
	orrs	r3, r3, r2
	mov	r0, r3
	adds	r7, r7, #12
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	insertfield, .-insertfield
	.align	1
	.global	playing
	.syntax unified
	.thumb
	.thumb_func
	.type	playing, %function
playing:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	sub	sp, sp, #28
	add	r7, sp, #0
	movs	r3, #128
	strb	r3, [r7, #23]
	ldrb	r3, [r7, #23]	@ zero_extendqisi2
	lsls	r3, r3, #1
	str	r3, [r7, #16]
	ldrb	r3, [r7, #23]
	lsls	r3, r3, #1
	strb	r3, [r7, #15]
	ldrb	r3, [r7, #23]	@ zero_extendqisi2
	mvns	r3, r3
	str	r3, [r7, #8]
	ldrb	r3, [r7, #23]
	mvns	r3, r3
	strb	r3, [r7, #7]
	nop
	adds	r7, r7, #28
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	playing, .-playing
	.align	1
	.global	floatadd
	.syntax unified
	.thumb
	.thumb_func
	.type	floatadd, %function
floatadd:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r7}
	sub	sp, sp, #12
	add	r7, sp, #0
	vstr.32	s0, [r7, #4]
	vstr.32	s1, [r7]
	vldr.32	s14, [r7, #4]
	vldr.32	s15, [r7]
	vadd.f32	s15, s14, s15
	vmov.f32	s0, s15
	adds	r7, r7, #12
	mov	sp, r7
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	floatadd, .-floatadd
	.global	__aeabi_dadd
	.align	1
	.global	doubleadd
	.syntax unified
	.thumb
	.thumb_func
	.type	doubleadd, %function
doubleadd:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	sub	sp, sp, #16
	add	r7, sp, #0
	vstr.64	d0, [r7, #8]
	vstr.64	d1, [r7]
	ldrd	r2, [r7]
	ldrd	r0, [r7, #8]
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r3, r1
	vmov	d7, r2, r3
	vmov.f32	s0, s14
	vmov.f32	s1, s15
	adds	r7, r7, #16
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.size	doubleadd, .-doubleadd
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
