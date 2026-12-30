
#include <stdio.h>
#include <string.h>

int main(int argc, char *argv[])
{
    if (argc < 2)
    {
        fprintf(stderr, "Usage: medvedSay \"message\"\n");
        return 1;
    }

    char *message = argv[1];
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
    printf("    medved\n");

    return 0;
}
