#include "Task1.h"
#include "functions.h"

// Initialization of Variables
int global_initialized = 4;
int global_uninitialized;
const int values[4] = {2, 4, 6, 8};
const char *message = "Testing"; //This is a pointer that just has the address of the first letter.

int main(void) {
    int result_add; //uninitialized Variables
    int result_mult;
    int result_count1;
    int result_count2;

    //Call functions 
    result_add = add(values[0], values[2]);
    result_count1 = count_initialized();

    result_mult = multiply(result_add, result_count1); // 88 
    result_count2 = count_uninitialized(); // 1

    global_uninitialized = result_count1 + result_add; // 11 + (2+6) = 19

    char first_char = message[0]; //Should return T (value in decimal 84)

    return global_uninitialized + first_char; // 19 + 84
}