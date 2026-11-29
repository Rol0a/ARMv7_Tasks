#include "Task2.h"
#include "funct.h"

// Initialization of Variables
int nums[5] = {20, 12, 0, -5, -10};

//Function counting number of negatives in an array
int negcount(const int *p, int n) {
    int count = 0;
    const int *end = p + n; //This assigns a pointer that indicates where the array ends.
    while (p < end) { // As long as P is inside the array
        if (*p < 0) count++; //Compare what's at P with 0
        p++;          // move to the next element
    }
    return count;
}

//Function that returns the result of a function that is in another file
int plus1(int x, int y) {
    return adder2(x, y) + 1;
}

// Function that uses 6 arguments
int sixargum(int a, int b, int c, int d, int e, int f) {
    return a + b + c + d + e + f;
}

//Function that uses a recursive factorial
unsigned long long recfact(unsigned int n) {
    if (n <= 1) {                    // base case: stop here
        return 1;
    }
    return n * recfact(n - 1);     // recursive case: n × (n-1)!
}

