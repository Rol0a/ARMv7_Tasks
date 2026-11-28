# 0 "Task1.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "Task1.c"
# 1 "Task1.h" 1





extern int global_initialized;

extern int global_uninitialized;


extern const int values[4];
# 2 "Task1.c" 2
# 1 "functions.h" 1



int add(int a, int b);
int multiply(int a, int b);

int count_initialized(void);
int count_uninitialized(void);
# 3 "Task1.c" 2


int global_initialized = 4;
int global_uninitialized;
const int values[4] = {2, 4, 6, 8};
const char *message = "Testing";

int main(void) {
    int result_add;
    int result_mult;
    int result_count1;
    int result_count2;


    result_add = add(values[0], values[2]);
    result_count1 = count_initialized();

    result_mult = multiply(result_add, result_count1);
    result_count2 = count_uninitialized();

    global_uninitialized = result_count1 + result_add;

    char first_char = message[0];

    return global_uninitialized + first_char;
}
