#include "Task4.h"
#include "funct.h"
#include <stdint.h> //Deleting this line makes the code not compile although VSCode says it's not used???

//  Inlining and tail calls

static int statichelp(int x) {
    return x * 3;
}

int helpcall(int x) {
    return outside(statichelp(x));
}

//Volatility Loops

//With volatile
void loopvolatile(void) {
    while ((*(volatile uint32_t *)0x40001000u & 1u) == 0) { } //uint is a declaration within stdint.h module.
}

//Without volatile
void loopplain(void) {
    while ((*(uint32_t *)0x40001000u & 1u) == 0) { }
}


//INTERRUPTIONS!!!!
int flag;
volatile int vflag;

//Interrupt handler
void flaghandler(void) {
    flag = 1;
    vflag = 1;
}

//Without volatile
void waitflag(void) {
    while (flag == 0) { }
}

//With volatile
void waitvflag(void) {
    while (vflag == 0) { }
}


//Signed Overflows (how it handles bigger numbers)

int funct3(int x) {
    return x + 1 > x;
}
