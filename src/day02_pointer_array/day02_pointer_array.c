#include <stdio.h>

int main(void) {
    char buf[8] = "ABC";

    for (int i = 0; i < 12; i++) {
        printf("buf[%d] addr=%p value=0x%02x\n",
               i, (void *)&buf[i], (unsigned char)buf[i]);
    }

    return 0;
}
