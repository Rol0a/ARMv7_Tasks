#include "functions.h"

// Function 1: Sum
int add(int a, int b)
{
    return a + b;
}

// Function 2: Multiplication
int multiply(int a, int b)
{
    return a * b;
}

// Function 3: Initialized static variable
int count_initialized(void)
{
    static int counter = 10;

    counter++;

    return counter;
}

// Function 4: Uninitialized static variable
int count_uninitialized(void)
{
    static int counter;

    counter++;

    return counter;
}