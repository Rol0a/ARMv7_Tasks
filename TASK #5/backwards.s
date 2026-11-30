f1:
    mov     r3, r0          //Moves whatever is on R0 to R3.
    cbz     r0, .L4         //Compare, Branch if Zero (Compare R0 to 0 and Branch to L4)
    movs    r0, #0          //Move and Set flags (Assigns 0 to R0) ---- Comes back here after .L4
.L3:
    subs    r2, r3, #1      // Substract and set flags (R2 = R3-1). Turns on N flag as 0 - 1 = -1.
    ands    r3, r3, r2      // Bitwise Logical AND and set flags (R3 = R3 & R2). R2 has 0xFFFFFF and R3 has 0 so this returns 0 and re-sets up the flag.
    add     r0, r0, #1      // Sum (R0= R0+1) no flags set
    bne     .L3             // Branch if Not Equal (Checks if Zero Flag is Off). Z = 0 branches, if Z = 1, keeps going.
    bx      lr              // Branch and Exchange, goes to the direction state in the link register (what's that return direction?)
.L4:
    bx      lr          // Branch and Exchange, Goes back to the direction stated in the Link Register (Pointer)
    
    //ANALYSIS: R0 is a return value when calling a function, so we know that we are counting something. Another thing is that the operation in the end is R3 = (R3-1) & R3
    so this behavior decreases the value of itself and then masks those two numbers together to do the same recursively until it reaches 0. 

f2:
    mov     r3, r0          // This does exactly the same thing as the first function! 
    cbz     r0, .L10        // We now have a new variable that we know can't be 0 for this code to continue.
    movs    r0, #0          // Variable initialization
.L9:
    ldrd    r2, r3, [r3]    //Load Register Dual (immediate): It seems like this takes whatever is in the ADDRESS of R3 and separates it in both R3 and R2
    add     r0, r0, r2      // This sums R0 = R0 + R2, so our return value is whatever was put into R2. It seems like this is going to return the address of R3.
    cmp     r3, #0          // Compare with immediate, turns on zero flag, negative flag and so on.
    bne     .L9             // If Z = 0 branches, so finishes the function.
    bx      lr              // return
.L10:
    bx      lr              // Return 


    //ANALYSIS: The Compare is just, really R3 - 1 but it doesn't affect our register afterwards. What LDRD really does is take the address of R3 and put the next two word into itself and R2.
    What this would do is change R3 to a new value of whatever was those two bytes ahead. So what the function does is just tell whatever is 1 word ahead of R3.  R3 is a pointer. So this 
    is really just returning the sum of values of R3 and R3 has to be a list.

f3:
    mov     r2, r0      // Variable initialization.
    cbz     r0, .L15    // If variable 0 then return 0.
    push    {r4}        // Push what's in R4 to the stack
    ldr     r4, .L21    // Put the value of L21 into R4.
    movs    r0, #0      // Put the return variable in 0.
.L14:
    umull   r1, r3, r4, r2 // Unsigned Multiply Long (64bit operation). R1 stores the lower 32bits, R3 the higher 32bits. R4 and R2 are the multipliers, R2 is our variable and R4 is the word assigned in L21
    lsrs    r3, r3, #3     // Local Shift Right (Update Flags). Shifts right R3 (000XX) leaving only it's two highest bits. 
    mov     ip, r2         // IP = R12, copy whatever is in R2 to R12.
    add     r1, r3, r3, lsl #2  // R1 = R3 + lsl#2 R3 
    sub     r1, r2, r1, lsl #1 // R1 = R2 + lsl#1 R1 
    cmp     ip, #9  // Compare R12 with 9.
    add     r0, r0, r1  // R0 = R0 + R1
    mov     r2, r3  // Save whatever is in R3 to R2.
    bhi     .L14    // Branch if Higher. Jumps to the start of the function.
    ldr     r4, [sp], #4    // Load Register, R4 with the value of the Stack Pointer shifted left 4.
    bx      lr
.L15:
    bx      lr // Return the function.
.L21:
    .word   -858993459

    //ANALYSIS: So for starters this function has a push/pop function in which we take out the value of R4 to go fetch a word (4 bytes) and keep that value. After it does that we start our
    function with the usuals. We are going to use the <stdint.h> library since we are going to make a 64bit operation. It seems like we keep the address of R2, then do some operations to R1.
    Then we take the value of the address and compare it with 9 for some reason. After all of that, we just Sum R1 to the return value, repeat if the value of IP is bigger than 9, and then
    put the value of the function address + 4 into R4. I don't know what this code does, will just recreate it by hand translating assembler directly.

f4:
    ldrb    r1, [r0] // Load Register Byte (register), Loads the value of R0 to R1.
    sub     r3, r1, #48 // R3 = R1 - 48
    uxtb    r1, r3 // Unsigned Extend Byte, extracts an 8-bit value from a R3, zero extends it to 32 bits, and writes the result to R1
    cmp     r1, #9 // Compare R1 to 9
    mov     r2, r0 // Charge R2 with whatever R0 has, R0 is our result!
    mov     r0, #0
    bhi     .L26 // Branch if Higher if(R0<=9)
.L25:
    ldrb    r1, [r2, #1]! // Loads R2 with an offset of 1 to R1, and updates the pointer of R2?
    add     r0, r0, r0, lsl #2   // R0 = R0 + R0>>2
    add     r0, r3, r0, lsl #1   // R0 = R3 + R0>>1
    sub     r3, r1, #48          // R3 = R1 + 48 
    uxtb    r1, r3               // Does the same thing as above (if Condition passed then Encode Specific operations, rotate it and Zero Extend)
    cmp     r1, #9              // Compare R1 with 9
    bls     .L25               // Branch if Lower if(R1=>9)
    bx      lr                 // Return whatever is on R0.
.L26:
    bx      lr // Return 0

    //ANALYSIS: It seems like this time we've got two conditionals, our return variable has to be lower than 9 while one factor has to be bigger than 9. We are loading something other
    than just an int because we're utilizing LDRB instead of MOV. 48, 9 and such are too specific numbers as to have them here. I don't know what this function does so i'll just re-write it
    in C.