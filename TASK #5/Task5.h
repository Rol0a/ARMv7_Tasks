#ifndef TSK5
#define TSK5
#include <stdint.h>

struct Node { //Declaration of the struct so we can have the function 2 actually work.
    int data;
    struct Node *next;
};


int count_sum(int a); // Function 1. 
int linkedlist(struct Node *head); // Function 2.
uint32_t strangemath(uint32_t y); // Function 3
unsigned int somereason(const char *s); // Function 4

#endif