#ifndef TSK4
#define TSK4

//Inlining and tail calls
int helpcall(int x);

//Changing volatility loops
void loopvolatile(void);
void loopplain(void);

//Interrupt flag loops
extern int flag;
extern volatile int vflag;
void flaghandler(void);
void waitflag(void);
void waitvflag(void);

//Signed overflow
int funct3(int x);

#endif
