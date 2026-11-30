#include <stdint.h>
#include "Task5.h"
#include <stddef.h>

// Declaration of Variables
int x = 5; // Belongs to Function 1
unsigned int word = -858993459;

// First Function
int count_sum(int x){
    if (x==0){
        return 0; //This pretty much means the first block of the function in which R3 = R0 to then have CBZ
    }

    int count = 0; // This variable initialization is  MOVS R0, 0;

    while (x!=0){ // What this generates is the BNE
        x = x & (x  - 1); // This is the math that we've declared before that did something.
        count++; // This is just ADD R0, R0 + 1
    }
    return count; //This is the BX, RL
}

// Second Function
int linkedlist(struct Node *p){ 
    if (p == NULL)  //As long as the pointer is not on the end of the list
        return 0;

    int sum = 0;

    while (p != NULL) { //As long as we haven't finished the end of the list.
        sum += p->data; //  in this case we sum up all of the values of the list.
        p = p->next; // This is how you move the pointer. For future reference for myself.
    }

    return sum;
}

// Function 3 - Don't understand what it does, just coppied directly from the assembler.
uint32_t strangemath(uint32_t y)
{
    uint32_t result = 0;
    uint32_t upper32 = 0;
    uint32_t lower32 = 0;

    if (y == 0) {
        return 0;
    }

    uint32_t z = word;

    do {
        // UMULL
        uint64_t mult = (uint64_t)y * z;

        uint32_t upper32 = (uint32_t)(mult >> 32);

        // LSRS
        upper32 = upper32 >> 3;

        // ADD
        uint32_t lower32 = upper32 + (upper32 << 2);

        // SUB
        lower32 = y - (lower32 << 1);

        // R0 + R1
        result = result + lower32;

        // the whole CMP and such
        uint32_t previous_y = y;
        y = upper32;

        if (previous_y <= 9) { // This is BHI
            break;
        }

    } while (1);

    return result;
}

// Function 4
unsigned int somereason(const char *s)
{
    unsigned int n = 0;
    unsigned char d = (unsigned char)(*s - 48); // Assigning (unsigned char) is what gives out UXTB.

    // bhi
    if (d > 9)
        return 0;
    // bls
    while (d <= 9) {
        // ldrb r1, [r2, #1]!
        s++;

        n = n + (n << 2);
        n = d + (n << 1);

        d = (unsigned char)(*s - 48);
    } 

    return n;
}