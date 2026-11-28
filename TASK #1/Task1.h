#ifndef TSK1  //#ifndef is a directive check to see if the macro has been defined
#define TSK1 //#define creates a named value or code snippet named "macro"

// Global Variables

extern int global_initialized; //Extern declares that the variable is declared somewhere else
                               // int declares the type
extern int global_uninitialized;

// Constant Array
extern const int values[4]; //What makes the array constant is const
                           // This piece of code dictates that there will be an array that is exactly 4 values long

#endif  // Closes the directive check.