#include <stdio.h>

int main(void) {
    int a = 10;
    int b = 20;
    char buf[16] = "hello";

    printf("&a   = %p\n", (void *)&a);
    printf("&b   = %p\n", (void *)&b);
    printf("buf  = %p\n", (void *)buf);

    return 0;
}
