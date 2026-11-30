#ifndef FUNCS6
#define FUNCS6
#include <stdint.h> 

int32_t max_i32(const int32_t *a, uint32_t n);         //Signed maximum of a[0..n-1], needs n >= 1
uint32_t sum_mapped(uint32_t (*fn)(uint32_t), const uint32_t *a, uint32_t n);    //fn(a[0]) + ... + fn(a[n-1]), returns 0 if n == 0

#endif
