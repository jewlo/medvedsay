
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define WIDTH 40

int main(int argc, char *argv[])
{
    int width = WIDTH;
    int dead = 0;
    char *message = NULL;

    // Read arguments
    for (int i = 1; i < argc; i++)
    {
        if (strcmp(argv[i], "-d") == 0)
            dead = 1;

        else if (strcmp(argv[i], "-W") == 0 && i + 1 < argc)
            width = atoi(argv[++i]);

        else
            message = argv[i];
    }

    if (!message)
        return 1;

    if (width < 1)
        return 1;

    int length = strlen(message);

    // Top border
    printf(" ");
    for (int i = 0; i < length + 2; i++)
        printf("_");
    printf("\n");

    // Message
    printf("< %s >\n", message);

    // Bottom border
    printf(" ");
    for (int i = 0; i < length + 2; i++)
        printf("-");
    printf("\n");

    // Medved
    printf("Medved\n");

    return 0;
}
