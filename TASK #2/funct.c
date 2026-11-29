#include "funct.h"

// global variables
int a = 6;
int b = 7;

int adder2(int x, int y) {
    return x + y;
}

int main(void) {
    int sum = adder2(a, b);    // sum = 13
    printf("%d\n", sum);
    return 0;
}