.syntax unified
.thumb
.text
                                @ I didn't know this was the correct way to make comments in assembler.
.global max_i32
.type max_i32, %function
.thumb_func

max_i32:
    mov     r2, r0              @ r2 = pointer to current element
    ldr     r0, [r2]            @ r0 = first element: initial maximum
    adds    r2, r2, #4          @ advance pointer by one int32_t 

    subs    r1, r1, #1          @ first element has been processed
    beq     .Lmax_done          @ if nothing remains, return

.Lmax_loop:
    ldr     r3, [r2]            @ r3 = next candidate
    adds    r2, r2, #4          @ advance pointer

    cmp     r3, r0              @ compare candidate against maximum
    it      gt                 @ conditionally execute next instruction
    movgt   r0, r3              @ if candidate > maximum, update maximum

    subs    r1, r1, #1          @ one fewer element remains
    bne     .Lmax_loop          @ repeat if remaining count is not zero

.Lmax_done:
    bx      lr                 @ return maximum in r0

.size max_i32, .-max_i32


.global sum_mapped
.type sum_mapped, %function
.thumb_func
sum_mapped:
    push    {r4-r8, lr}         @ save 24 bytes; preserve stack alignment

    mov     r4, r0              @ r4 = callback address
    mov     r5, r1              @ r5 = pointer to current element
    mov     r6, r2              @ r6 = remaining count
    movs    r7, #0              @ r7 = accumulated sum

    cmp     r6, #0              @ explicitly compare count against zero
    beq     .Lsum_done          @ empty array: return zero

.Lsum_loop:
    ldr     r0, [r5]            @ callback argument = current element
    adds    r5, r5, #4          @ advance pointer

    blx     r4                 @ call fn(r0); result comes back in r0

    adds    r7, r7, r0          @ sum += result, modulo 2^32
    subs    r6, r6, #1          @ one fewer element remains
    bne     .Lsum_loop          @ repeat if elements remain

.Lsum_done:
    mov     r0, r7              @ place result in return register
    pop     {r4-r8, pc}         @ restore saved registers and return

.size sum_mapped, .-sum_mapped