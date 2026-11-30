<h1 align="center"> MASTER NOTES</h1>

<p align="center">
  <i>ALL TASKS HERE</i>
</p>

---

My intent within the assesment was to write dedicated note per task, so you'll see a bunch of .md files all with the name "NOTES" that have a template on the things I learned, summary and what would need to be a more descriptive definition of each part of the code. Due to time constraints, I won't be doing that, but I wanted to make it note that, that would be my proper way to  documentate my work. 

## Summary of the task 1:

The purpose of task 1 was to make a general understanding of the compiling pipeline, as declared in instructions.txt, the pipeline goes form pre-processing, assembly code, assembled code (object files), linked executables (elf files), dissassembled code (symbols). One of the key understandings of Task 1 was the different level of optimizations that a compiler goes through, for example, a higher level of optimization calculates what values are gonna keep being the same within the code and keeps it as a value in a register and the operations that led to that value are deleted from the assembly code. 

---
### How does Assembly gets the address of global variables and what does the linker fill in?

ARMv7 utilizes "Thumb" instructions, meaning, instructions that only handle 32 bits. So to get the address (a bigger number of 32 bits), the compiler stores it as a .word, when that resource is needed it loads it as a LDR.
```asm
	ldr	r2, .L3          //  r2 = &global_uninitialized  (read from the pool)
	str	r3, [r2]         //  global_uninitialized = r3
	ldr	r3, .L3+4        //  r3 = &message
	ldr	r3, [r3]         //  r3 = message  (the address of "Testing")
	ldrb	r3, [r3]         //  r3 = message[0] = 'T'
	...
.L3:
	.word	global_uninitialized
	.word	message
```
A linker is just a part of the compiler that properly connects the CPU interface with the code that was made, that being, connecting the files with all it's dependencies so it's all in one place. Thanks to GCC we can look at it:

        BEFORE LINKING:
```obj
   e:	f7ff fffe 	bl	0 <add>
			e: R_ARM_THM_CALL	add
  4c:	00000000 	.word	0x00000000
			4c: R_ARM_ABS32	global_uninitialized
  50:	00000000 	.word	0x00000000
			50: R_ARM_ABS32	message
```
       AFTER LINKING:
```dis
    8164:	0000a93c 	.word	0x0000a93c     // global_uninitialized
    8168:	0000a3d0 	.word	0x0000a3d0     // message
```
Another file that is built within the linkers are "maps", these files are an intermmediate step within the linker that tell memory where things are. What the linker does it's take away the processor's preocupation of knowing where things are and just gives it directly.
---

### What is .LANCHOR0

.LANCHOR0 is a label made by GCC, the compiler puts it at the start of where variables are supposed to go.

```asm
	.data
	.set	.LANCHOR1,. + 0     // message at +0, global_initialized at +4
message:	.word	.LC0
global_initialized:	.word	4
	.bss
	.set	.LANCHOR0,. + 0     // global_uninitialized at +0
global_uninitialized:	.space	4
...
.L4:	.word	.LANCHOR1
	.word	.LANCHOR0
```

According to the ARM docummentation (and someone on stack overflow) it's purpose it's to emit a single direction for each constant and variable in the code. 

---

### Using nm and the map file, which section does each variable, the string literal and each function end up in, and why?

nm reads the symbols of an object or elf file and gives each one a letter that says which section it lives in: T is .text (code), D is .data, B is .bss, R is .rodata and U means undefined (it lives in another file and the linker has to find it). Uppercase means it's global and lowercase means it's local to its file (static). The -n just sorts them by address. In the object file everything starts at 0 because the real addresses are only given by the linker.

```nm
arm-none-eabi-nm -n Task1_O0.o
         U add                    // lives in functions.c, the linker resolves it
         U count_initialized
         U count_uninitialized
         U multiply
00000000 D global_initialized
00000000 B global_uninitialized
00000000 T main
00000000 R values
00000004 D message
```

The map file is where you can see where everything ended up after linking, how big it is and which .o it came from:

```map
 .text          0x00008118       0x54 Task1_O0.o
                0x00008118                main
 .text          0x0000816c       0x7c functions_O0.o
                0x0000816c                add
                0x00008188                multiply
                0x000081a6                count_initialized
                0x000081c8                count_uninitialized
 .rodata        0x00009374       0x18 Task1_O0.o
                0x00009374                values
 .data          0x0000a3cc        0x8 Task1_O0.o
                0x0000a3cc                global_initialized
                0x0000a3d0                message
 .data          0x0000a3d4        0x4 functions_O0.o
 .bss           0x0000a93c        0x4 Task1_O0.o
                0x0000a93c                global_uninitialized
 .bss           0x0000a940        0x4 functions_O0.o
```

The .data and .bss from functions_O0.o don't have a name in the map because they are the two static counters, those only show up in the elf symbols:

```nm
0000a3d4 d counter.1              // static int counter = 10;
0000a940 b counter.0              // static int counter;
```

So, where everything goes and why:

The functions main, add, multiply, count_initialized, and count_uninitialized go into .text, which contains executable code and typically lives in flash. global_initialized goes into .data because its initial value must be stored in the program. Meanwhile, global_uninitialized goes into .bss because C implicitly initializes it to zero. Instead of storing those zeros in the executable, .bss records the required space, and startup code clears that memory. The values array goes into .rodata because it is declared const. However, message goes into .data as its declaration, const char *, makes the characters read-only through that pointer, but the pointer itself can still change. The string literal "Testing" is stored separately in .rodata; together, the 16-byte values array and the 8-byte "Testing\0" string account for the 0x18 bytes of .rodata from Task1_O0.o. The function-local declarations static int counter = 10 and static int counter go into .data and .bss, respectively, because static variables exist for the entire program and follow the same storage rules as globals. GCC gives them distinct names, counter.1 and counter.0, to prevent clashes, which I found amusing as it seems like it understands common-made code. Ordinary local variables in main, such as result_add and result_mult do not have their own sections: at -O0, they typically occupy stack space, while at -O2, they may remain in registers or be removed entirely. 

The linker then merges these into the final ELF’s .text and .rodata output sections.

```map
 .text.startup  0x0000800c       0x38 Task1_O2.o
                0x0000800c                main
 .rodata.str1.4
                0x00009308        0x8 Task1_O2.o
 .rodata        0x00009310       0x10 Task1_O2.o
                0x00009310                values
```

---

### Why does the string literal have no symbol?

In C, "Testing" is an array that doesn't have a name, the only thing with a name is message, which is the pointer that holds where the string starts. LC0 is a name that was assigned by assembler itself so it's local.

```asm
.LC0:
	.ascii	"Testing\000"
	...
message:
	.word	.LC0            // message is just the address of .LC0
```

The fact that Testing is an array gives problems to the linker, as it needs to store whatever is in "message". Is like having an amazon order with the right address but not know what the package is. So what the linker does is that, because the object file says so, you know the package weights an specific value (in the case of Testing that is 0x10) and it also gets an instruction that tells it to directly store the address in .rodata, so when the time to link comes, the linker opens up the package to be able to recreate it and deliver it. As optimization levels advance, it just stores it in a specific section of .rodata

---

### Comparing -O0 with -O2: does anything disappear, and why?

The bigger the level the optomization, the more the compiler does. As mentioned before and in other documents, the compiler decides to simplify the processes that does commonly and reduces the amount of instructions it takes to complete it. 

```asm
add:                    // -O0
	push	{r7}
	sub	sp, sp, #12
	add	r7, sp, #0
	str	r0, [r7, #4]    // save a in the stack
	str	r1, [r7]        // save b in the stack
	ldr	r2, [r7, #4]    // load a back
	ldr	r3, [r7]        // load b back
	add	r3, r3, r2
	mov	r0, r3
	adds	r7, r7, #12
	mov	sp, r7
	ldr	r7, [sp], #4
	bx	lr
```

```asm
add:                    // -O2
	add	r0, r0, r1
	bx	lr
```

 No function or global variable disappears, all of them are still in the symbol table at -O2:

```nm
0000800c T main
00008150 T add
00008154 T multiply
0000815c T count_initialized
0000816c T count_uninitialized
00009310 R values
0000a364 D message
0000a368 D global_initialized
0000a36c d counter.1
0000a8d4 B global_uninitialized
0000a8d8 b counter.0
```

At -O2, globals remain because other files might use them, but unused results need no storage, first_char is used directly from a register, redundant loads disappear, and the local-variable stack frame and r7 frame pointer are removed. Calls to multiply and count_uninitialized remain because they may have or do have side effects, while Task1_O2.o’s .text section becomes empty because main moves to .text.startup.

---

### What did #include and the macros turn into in the -E output?

-E produces a .i file containing preprocessed C in which headers are inserted pieces of code and comments are removed. The macros become again the same block of code that represent the function that they are assigned to have. 

## Summary of the task 2:

The purpose of task 2 was to better observe the differences between the optimization levels of the compiler. The functions coded were a counter of negatives in an array, a caller of a value that is stated in another file, a function that uses 6 arguments and a recursive factorial. A notable result out-of-the gate without inspection is that the assembly code of O2 is 120 lines while the O0 is 180 lines.

---
### What happened to the recursion in the factorial at -O2?
The recursion factorial became a loop. The recursive funciton can be predicted so the compiler does so, in O0 the compiler keeps different values in the stack and moves them around to actually see what the value is calculated each time.
```asm
recfact:                           // O0 complexity
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r7, r8, r9, lr}        //Saves six registers for each recursive call
	sub	sp, sp, #8
	add	r7, sp, #0
	str	r0, [r7, #4]              // Spills the values into the registers
	ldr	r3, [r7, #4]
	cmp	r3, #1
	bhi	.L11
	mov	r4, #1
	mov	r5, #0
	b	.L12
.L11:
	ldr	r3, [r7, #4]      // Reloads each time
	movs	r2, #0
	mov	r8, r3
	mov	r9, r2
	ldr	r3, [r7, #4]
	subs	r3, r3, #1
	mov	r0, r3
	bl	recfact     
	mov	r2, r0
	mov	r3, r1
	mul	r0, r2, r9
	mul	r1, r8, r3      // Does each operation declared, no steps missed. 
	add	r1, r1, r0
	umull	r4, r5, r8, r2
	adds	r3, r1, r5
	mov	r5, r3
  ```

```asm
recfact:              //O2 complexity
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1              // Tests directly, no more stack calls
	bls	.L21
	push	{lr}              // Saves only the LR
	mov	ip, #0
	mov	r3, r0
	mov	r1, ip
	movs	r0, #1
.L14:
	mul	r2, r0, ip          //Created a loop with BLS
	adds	lr, r3, #-1
	mla	r2, r3, r1, r2        // One instruction for all operations
	umull	r0, r1, r0, r3
	mov	r3, lr
	sbc	ip, ip, #0
	cmp	r3, #1
	add	r1, r1, r2
	bne	.L14
	ldr	pc, [sp], #4        // Repeats without Stack Usage.
.L21:
	movs	r0, #1
	movs	r1, #0
	bx	lr
	.size	recfact, .-recfact
	.global	nums
	.data
	.align	2
	.type	nums, %object
	.size	nums, 20
  ```
The main difference is that in O2, the compiler opted for maintaining the values within the registers and avoided stack space, as well as created a loop instead of calling the function each time. 

---

### Which registers hold the arguments and the return value? Where do the fifth and sixth arguments go?
The first four arguments use R0-R3 while arguments 5 and 6 become part of the stack.

```asm
sixargum:           //O2
    add r0, r0, r1     // a + b
    add r0, r0, r2     // + c
    ldr r1, [sp]       // Load e (5th argument)
    ldr r2, [sp, #4]   // Load f (6th argument)
    add r0, r0, r3     // + d
    add r0, r0, r1     // + e
    add r0, r0, r2     // + f
    bx  lr             // Return sum
  ```
As per AAPCS32 calling convention, registers 4-11 are reserved for local variables and preserved values. In O0 you can also see this, as the operations load all of the arguments into the stack frame but you can see that arguments 5 and 6 are already there.

---

### Which registers must a function preserve, and why does a function that calls another one save lr? Find a function that saves a register it never uses, and explain why.
We see this with the function of plus1. The calling convention tells us that R4-R11 are going to be reserved for values that other functions need (callee-saved). I don't completely understand this part but I think that when a function uses BL (branch with link), the link register gets overwritten with a new return address, so it saves a register that would otherwise not be used. (?)
---
### What does the -O0 code do with every local variable, and why is it so much longer?
As mentioned many times before, the lowest level of optimization stores parameters and locals in stack memory and reloads them every time they need it. This, in principle, is easier for debugging, but it does generate longer code to read.

 ``` asm
 negcount:
    push {r7}             // Save frame pointer
    sub  sp, sp, #20      // Reserve stack space
    add  r7, sp, #0       // Set frame pointer
    str  r0, [r7, #4]     // Save pointer p
    str  r1, [r7]         // Save n
    movs r3, #0           // count = 0
    str  r3, [r7, #12]    // Save count
    // ...
.L4:
    ldr  r3, [r7, #4]     // Reload p
    ldr  r3, [r3]         // Load *p
    cmp  r3, #0           // Is *p negative?
    bge  .L3              // Skip increment if not
    ldr  r3, [r7, #12]    // Reload count
    adds r3, r3, #1       // count++
    str  r3, [r7, #12]    // Save count
.L3:
    ldr  r3, [r7, #4]     // Reload p
    adds r3, r3, #4       // Move to next integer
    str  r3, [r7, #4]     // Save updated p
  ```

---
## Summary of the task 3:

The purpose of task 3 was to see a more direct connection between C functions and Assembler instructions. 

---
### What changes if every case of the larger switch just returns a different constant?
A switch  with few cases compiles into comparisons
  ```asm
smallswitch:
    cmp  r0, #1        // x == 1?
    beq  .L2           // Go to case 1
    cmp  r0, #2        // x == 2?
    beq  .L3           // Go to case 2
    cbnz r0, .L4       // If x != 0, use default
    b    func0         // Case 0: tail call
.L3:
    b    func2         // Case 2
.L2:
    b    func1         // Case 1
.L4:
    mov  r0, #-1       // Default return = -1
    bx   lr            // Return
  ```
A switch that is large with many instructions will use a Table Branch Byte, a more specific jump that structures things within a table domain in which all the values of the lookup are present:

  ```asm
    cmp  r0, #7             // Is x in 0..7?
    bhi  .L2                // Outside range: default
    tbb  [pc, r0]           // Jump using table entry x
.L4:
    .byte (.L11-.L4)/2      // Offset to one case
    // ...
.L3:
    movs r0, #7             // Set argument for case 7
    b    func7              // Tail call
.L11:
    movs r0, #0             // Set argument for case 0
    b    func0              // Tail call
  ```

---
### Analysis of a Struct in Assembler
The only thing worth noting around structs, padding and so on is that they reduce the amount of storage that they use for the program.

---

### What are the type and value of x << 1 and ~x? Write functions that return x << 1 as an int and as a uint8_t, and show where the assembly reveals the difference.
I don't know precisely. I understand that the compiler tries to fit the size of each variable it has by assigning it a specific amount of memory and not allowing it to use something else. The type of x << 1 is an int, as well as the ~x, thing is, ~x overflows the 32bit size in which is stored.

  ```asm
shl_int:
    lsls r0, r0, #1     // 128 << 1 = 256
    bx   lr

shl_u8:
    lsls r0, r0, #1     // Result = 256
    uxtb r0, r0         // Keep bits [7:0] = 0
    bx   lr

not_int:
    mvns r0, r0         // ~128 = 0xFFFFFF7F (-129)
    bx   lr

not_u8:
    mvns r0, r0         // Invert all 32 bits
    uxtb r0, r0         // Keep bits [7:0] = 127
    bx   lr
  ```
You can see in the assembly code that the instructions changed, but i wouldn't be able to specify why.

---
### Adding two floats versus adding two doubles. Why does one of them turn into a function call?
 Making this function allows us to see that the Cortex-M4 has an integrated function to deal with floats (so it's hardware), while the double addition does require of different instructions. More precisely, double turns into a call because it doesn't have precise hardware to deal with the function.
  ```asm
  floatadd:
    vadd.f32 s0, s0, s1   // Hardware float addition
    bx       lr          // Return float in s0

doubleadd:
    push {r3, lr}        // Save return address; align stack
    vmov r0, r1, d0      // Move first double into r0:r1
    vmov r2, r3, d1      // Move second double into r2:r3
    bl   __aeabi_dadd    // Software double addition
    vmov d0, r0, r1      // Move result into d0
    pop  {r3, pc}        // Return
  ```

## Summary of the task 4:

The purpose of task 4 is to check the limits of optimizing functions nad how can one make more optimizable code, as this directly means faster computing times. This task utilized more bare-metal focused codes, as it uses more of the interrupt, input/output, peripherals logic that is commonly associated with IoT.

---
### Find a call that became b instead of bl. Why is that allowed?
The function helpcall is tail call, as it calls the function and returns its result without making any other arithmetic change. In O0 the function does the whole process of putting the code of the function there, but in O2 it just directly jumps to something outside the document. This is allowed as the linker will then connect what outside direction is and give means of coming back.

 ```asm
 helpcall:
    push {r7, lr}         // Save registers
    // ...
    bl   statichelp       // Call helper
    mov  r3, r0           // Copy result
    mov  r0, r3           // Prepare argument
    bl   outside          // Call outside
    // ...
    pop  {r7, pc}         // Return

// -O2
helpcall:
    add r0, r0, r0, lsl #1 // x * 3
    b   outside            // Tail call: return through outside
  ```
---
### Explain the difference in the assembly. What would happen on real hardware? Why does the same apply to a global flag that an interrupt handler sets?
A volatile design matters for hardware registers (I/O). A peripheral can change without the code acknowledging it, if we do not declare volatile, then it won't be able to actually do it's job. For example a push button connected to our Nucleo, if it's not a volatile then it wouldn't change states between pressed and non pressed.  A global flag matters to be volatile for the same exact reasons of responding to what the interrupt actually wants to do and how it may happen multiple times.

  ```asm
waitflag:
    ldr  r3, .L20        // Address of ordinary flag
    ldr  r3, [r3]        // Read once
    cbnz r3, .L17       // Leave if nonzero
.L19:
    b    .L19            // Otherwise loop forever

waitvflag:
    ldr  r2, .L26        // Address of volatile flag
.L23:
    ldr  r3, [r2, #4]    // Reload flag each time
    cmp  r3, #0          // Is flag zero?
    beq  .L23            // Keep waiting
```
---
### What does the compiler make of int f(int x) { return x + 1 > x; }, and why is it allowed to?
A signed overflow is undefined by the language, so it can always return true. The assembler code just shows that the function returns a MOVS #1 which means True and then gets out of the function. Anything that is nondefined by the language (like an overflow) just signals 1 by GCC.

## Summary of the task 5:

Task 5 is just creating functions in c based on assembler code, for the explanation of everything created check backwards.s and Task5.c. In backwards.s you can see my analysis as my way to solve it. For the most part, the process was looking up the manual what the operation in C is for each of the calls that Assembler does and recreate them logically, and based on that, infer a function of the code. 2/4 I actually defined what the code did. 

I recommend reading as backwards.s and then Task5.c for each function cronologically, as that's the way I did it.

## Summary of the task 6:
Task 6 was designed to connect a C file with an assembly file. The script "task6.c" was heavily modified through an AI debugger as the link from assembler through C wasn't working properly. The explanation on what the functions should output was also obtained from StackOverflow and ChatGPT.