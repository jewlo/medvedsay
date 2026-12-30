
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
//brdr top
    printf(" ");
    for (int i = 0; i < length + 2; i++)
        printf("_");
    printf("\n");
    //msg
    printf("< %s >\n", message);
    // Bottom border
    printf(" ");
    for (int i = 0; i < length + 2; i++)
        printf("-");
    printf("\n");
    //Medved yet to fucking get the ascii
    printf("    medved\n");
    return 0;
}