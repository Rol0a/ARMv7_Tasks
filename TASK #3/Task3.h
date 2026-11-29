#ifndef TSK3
#define TSK3

#include <stdint.h> //Gives fixed width types (uint8_t, uint16_t, uint32_t)

//Necessary things for the switch functions
int smallswitch(int x);    //Few cases, each calls a different function
int bigswitch(int x);      //Many consecutive cases, mixes constants and function calls

//Necessary things for the struct padding functions
struct sizing {            //Original order        offset  size
    uint8_t  id;           //                      0       1   + 3 bytes padding (value must start on a multiple of 4)
    uint32_t value;        //                      4       4
    uint8_t  status;       //                      8       1   + 1 byte padding (count must start on a multiple of 2)
    uint16_t count;        //                      10      2
    uint8_t  flags;        //                      12      1   + 3 bytes tail padding (size must be a multiple of 4)
};                         //sizeof = 16 (7 of them are padding)

struct sizing_reordered {  //Biggest to smallest   offset  size
    uint32_t value;        //                      0       4
    uint16_t count;        //                      4       2
    uint8_t  id;           //                      6       1
    uint8_t  status;       //                      7       1
    uint8_t  flags;        //                      8       1   + 3 bytes tail padding (size must be a multiple of 4)
};                         //sizeof = 12 (3 of them are padding)

unsigned int sizepadded(void);     //Returns sizeof(struct sizing)
unsigned int sizereordered(void);  //Returns sizeof(struct sizing_reordered)
uint32_t sumpadded(const struct sizing *s);              //Reads every field, so every offset shows up
uint32_t sumreordered(const struct sizing_reordered *s); //Same thing on the reordered struct

//Necessary things for the bit field functions
//Pretend control register:  [31:12] reserved | [11:8] PRESC | [7:0] reserved
#define PRESC_POS  8u                     //Position of the lowest bit of the field
#define PRESC_MASK (0xFu << PRESC_POS)    //4 bits wide -> 0x00000F00
uint32_t extractfield(uint32_t reg);               //Reads PRESC out of the register
uint32_t insertfield(uint32_t reg, uint32_t val);  //Writes val into PRESC, leaves the rest untouched

//Necessary things for the integer promotion function (uint8_t x = 0x80)
void playing(void);        //x << 1 and ~x stored as int and as uint8_t

//Necessary things for the float vs double functions
float  floatadd(float a, float b);
double doubleadd(double a, double b);

#endif
