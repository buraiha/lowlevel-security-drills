#include <stdio.h>

int main(int argc, char *argv[]) {
    char buf[8];

    if (argc < 2) {
        printf("usage: %s <text>\n", argv[0]);
        return 1;
    }

    snprintf(buf, sizeof(buf), "%s", argv[1]);
    printf("buf=%s\n", buf);

    return 0;
}
