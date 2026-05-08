#include <stdio.h>

void func(int x) {
    int local = x + 1;
    printf("local=%d\n", local);
}

int main(void) {
    func(41);
    return 0;
}
