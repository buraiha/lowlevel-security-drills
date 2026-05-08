#include <stdio.h>
#include <string.h>

int main(int argc, char *argv[]) {
    int authenticated = 0;
    char password[8];

    if (argc < 2) {
        printf("usage: %s <password>\n", argv[0]);
        return 1;
    }

    strcpy(password, argv[1]);

    if (authenticated) {
        printf("authenticated!\n");
    } else {
        printf("denied\n");
    }

    printf("authenticated=%d\n", authenticated);
    return 0;
}
