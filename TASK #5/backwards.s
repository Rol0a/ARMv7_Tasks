f1:
    mov     r3, r0
    cbz     r0, .L4
    movs    r0, #0
.L3:
    subs    r2, r3, #1
    ands    r3, r3, r2
    add     r0, r0, #1
    bne     .L3
    bx      lr
.L4:
    bx      lr
    
f2:
    mov     r3, r0
    cbz     r0, .L10
    movs    r0, #0
.L9:
    ldrd    r2, r3, [r3]
    add     r0, r0, r2
    cmp     r3, #0
    bne     .L9
    bx      lr
.L10:
    bx      lr

f3:
    mov     r2, r0
    cbz     r0, .L15
    push    {r4}
    ldr     r4, .L21
    movs    r0, #0
.L14:
    umull   r1, r3, r4, r2
    lsrs    r3, r3, #3
    mov     ip, r2
    add     r1, r3, r3, lsl #2
    sub     r1, r2, r1, lsl #1
    cmp     ip, #9
    add     r0, r0, r1
    mov     r2, r3
    bhi     .L14
    ldr     r4, [sp], #4
    bx      lr
.L15:
    bx      lr
.L21:
    .word   -858993459


f4:
    ldrb    r1, [r0]
    sub     r3, r1, #48
    uxtb    r1, r3
    cmp     r1, #9
    mov     r2, r0
    mov     r0, #0
    bhi     .L26
.L25:
    ldrb    r1, [r2, #1]!
    add     r0, r0, r0, lsl #2
    add     r0, r3, r0, lsl #1
    sub     r3, r1, #48
    uxtb    r1, r3
    cmp     r1, #9
    bls     .L25
    bx      lr
.L26:
    bx      lr