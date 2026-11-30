#include <stdint.h>
#include "task6.h"

static uint32_t twice(uint32_t x)
{
    return 2u * x;
}

volatile int32_t max_result;
volatile uint32_t mapped_result;
volatile uint32_t empty_result;

int main(void)
{
    const int32_t signed_values[] = {5, -2, 8};
    const uint32_t unsigned_values[] = {1u, 2u, 3u};

    max_result = max_i32(signed_values, 3u);
    mapped_result = sum_mapped(twice, unsigned_values, 3u);
    empty_result = sum_mapped(twice, unsigned_values, 0u);

    return (max_result != 8 || mapped_result != 12u || empty_result != 0u);
}
