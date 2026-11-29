#include "Task3.h"
#include "funct.h"

/* ---------------------------------- Switches ---------------------------------- */

//Switch with only a few cases
int smallswitch(int x) {
    switch (x) {
        case 0: return func0(x);
        case 1: return func1(x);
        case 2: return func2(x);
        default: return -1;
    }
}

//Same cases as bigswitch, but each one just returns a constant.
int bigswitch(int x) {
    switch (x) {
        case 0: return 10;
        case 1: return 25;
        case 2: return func4(x);
        case 3: return 42;
        case 4: return 7;
        case 5: return func3(x);
        case 6: return 64;
        case 7: return 18;
        default: return -1;
    }
}

//Declaration of Structs, really nothing happens here.
unsigned int sizepadded(void) {
    return sizeof(struct sizing);           //16
}

unsigned int sizereordered(void) {
    return sizeof(struct sizing_reordered); //12
}

uint32_t sumpadded(const struct sizing *s) {
    return s->id + s->value + s->status + s->count + s->flags;      //offsets 0, 4, 8, 10, 12
}

uint32_t sumreordered(const struct sizing_reordered *s) {
    return s->id + s->value + s->status + s->count + s->flags;      //offsets 6, 0, 7, 4, 8
}


//Bit field functions (?)
//Extract: keep only the field bits, then slide them down to bit 0
uint32_t extractfield(uint32_t reg) {
    return (reg & PRESC_MASK) >> PRESC_POS;
}

//Insert: clear the field bits, then OR in the new value moved up to the field position
uint32_t insertfield(uint32_t reg, uint32_t val) {
    return (reg & ~PRESC_MASK) | ((val << PRESC_POS) & PRESC_MASK);
}

// Extracting and playing with bits
void playing(void){
    uint8_t x = 0x80;
    int     a = x << 1;   // 256  
    uint8_t b = x << 1;   // 0    
    int     c = ~x;       // -129 
    uint8_t d = ~x;       // 127 
}


//Adder of Floats and Doubles 
float floatadd(float a, float b) {
    return a + b;       //done by the FPU in one instruction
}

double doubleadd(double a, double b) {
    return a + b;       //the FPU can't do this, so it becomes a call to a software routine
}
