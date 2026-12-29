#include <stdio.h>
#include "greeter.h"
#include "math_ops.h"

int main(void) {
    print_greeting("MinGW");
    printf("3 + 4 = %d\n", add(3, 4));
    printf("3 * 4 = %d\n", multiply(3, 4));
    return 0;
}
