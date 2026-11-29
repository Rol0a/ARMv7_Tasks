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
	.file	"Task3.c"
	.text
	.align	1
	.p2align 2,,3
	.global	smallswitch
	.syntax unified
	.thumb
	.thumb_func
	.type	smallswitch, %function
smallswitch:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #1
	beq	.L2
	cmp	r0, #2
	beq	.L3
	cbnz	r0, .L4
	b	func0
.L3:
	b	func2
.L2:
	b	func1
.L4:
	mov	r0, #-1
	bx	lr
	.size	smallswitch, .-smallswitch
	.align	1
	.p2align 2,,3
	.global	bigswitch
	.syntax unified
	.thumb
	.thumb_func
	.type	bigswitch, %function
bigswitch:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #7
	bhi	.L7
	tbb	[pc, r0]
.L9:
	.byte	(.L16-.L9)/2
	.byte	(.L17-.L9)/2
	.byte	(.L14-.L9)/2
	.byte	(.L13-.L9)/2
	.byte	(.L12-.L9)/2
	.byte	(.L11-.L9)/2
	.byte	(.L10-.L9)/2
	.byte	(.L8-.L9)/2
	.p2align 1
.L17:
	movs	r0, #25
	bx	lr
.L16:
	movs	r0, #10
	bx	lr
.L8:
	movs	r0, #18
	bx	lr
.L11:
	movs	r0, #5
	b	func3
.L10:
	movs	r0, #64
	bx	lr
.L14:
	movs	r0, #2
	b	func4
.L13:
	movs	r0, #42
	bx	lr
.L12:
	movs	r0, #7
	bx	lr
.L7:
	mov	r0, #-1
	bx	lr
	.size	bigswitch, .-bigswitch
	.align	1
	.p2align 2,,3
	.global	sizepadded
	.syntax unified
	.thumb
	.thumb_func
	.type	sizepadded, %function
sizepadded:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #16
	bx	lr
	.size	sizepadded, .-sizepadded
	.align	1
	.p2align 2,,3
	.global	sizereordered
	.syntax unified
	.thumb
	.thumb_func
	.type	sizereordered, %function
sizereordered:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #12
	bx	lr
	.size	sizereordered, .-sizereordered
	.align	1
	.p2align 2,,3
	.global	sumpadded
	.syntax unified
	.thumb
	.thumb_func
	.type	sumpadded, %function
sumpadded:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0]	@ zero_extendqisi2
	ldrb	ip, [r0, #8]	@ zero_extendqisi2
	ldr	r1, [r0, #4]
	ldrh	r2, [r0, #10]
	ldrb	r0, [r0, #12]	@ zero_extendqisi2
	add	r3, r3, ip
	add	r3, r3, r1
	add	r3, r3, r2
	add	r0, r0, r3
	bx	lr
	.size	sumpadded, .-sumpadded
	.align	1
	.p2align 2,,3
	.global	sumreordered
	.syntax unified
	.thumb
	.thumb_func
	.type	sumreordered, %function
sumreordered:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #6]	@ zero_extendqisi2
	ldrb	ip, [r0, #7]	@ zero_extendqisi2
	ldr	r1, [r0]
	ldrh	r2, [r0, #4]
	ldrb	r0, [r0, #8]	@ zero_extendqisi2
	add	r3, r3, ip
	add	r3, r3, r1
	add	r3, r3, r2
	add	r0, r0, r3
	bx	lr
	.size	sumreordered, .-sumreordered
	.align	1
	.p2align 2,,3
	.global	extractfield
	.syntax unified
	.thumb
	.thumb_func
	.type	extractfield, %function
extractfield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ubfx	r0, r0, #8, #4
	bx	lr
	.size	extractfield, .-extractfield
	.align	1
	.p2align 2,,3
	.global	insertfield
	.syntax unified
	.thumb
	.thumb_func
	.type	insertfield, %function
insertfield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bfi	r0, r1, #8, #4
	bx	lr
	.size	insertfield, .-insertfield
	.align	1
	.p2align 2,,3
	.global	playing
	.syntax unified
	.thumb
	.thumb_func
	.type	playing, %function
playing:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	playing, .-playing
	.align	1
	.p2align 2,,3
	.global	floatadd
	.syntax unified
	.thumb
	.thumb_func
	.type	floatadd, %function
floatadd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vadd.f32	s0, s0, s1
	bx	lr
	.size	floatadd, .-floatadd
	.global	__aeabi_dadd
	.align	1
	.p2align 2,,3
	.global	doubleadd
	.syntax unified
	.thumb
	.thumb_func
	.type	doubleadd, %function
doubleadd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	vmov	r0, r1, d0
	vmov	r2, r3, d1
	bl	__aeabi_dadd
	vmov	d0, r0, r1
	pop	{r3, pc}
	.size	doubleadd, .-doubleadd
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
