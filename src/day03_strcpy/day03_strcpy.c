#include <stdio.h>
#include <string.h>

int main(int argc, char *argv[]) {
    char buf[8];

    if (argc < 2) {
        printf("usage: %s <text>\n", argv[0]);
        return 1;
    }

    strcpy(buf, argv[1]);
    printf("buf = %s\n", buf);

    return 0;
}
