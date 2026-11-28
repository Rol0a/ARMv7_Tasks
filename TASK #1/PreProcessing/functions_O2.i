# 0 "functions.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "functions.c"
# 1 "functions.h" 1



int add(int a, int b);
int multiply(int a, int b);

int count_initialized(void);
int count_uninitialized(void);
# 2 "functions.c" 2


int add(int a, int b)
{
    return a + b;
}


int multiply(int a, int b)
{
    return a * b;
}


int count_initialized(void)
{
    static int counter = 10;

    counter++;

    return counter;
}


int count_uninitialized(void)
{
    static int counter;

    counter++;

    return counter;
}
