/* Practical 6 (Lab 11-13): Linux memory management - malloc() and sbrk()
 * Student : Muzzammil | Roll No : 2610990061
 *
 * Before running, check the system memory from the terminal:
 *     free -h
 *     vmstat 1 3
 * Compile : gcc exp08.c -o exp08
 * Run     : ./exp08
 */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    void *start = sbrk(0);
    printf("Program by Muzzammil (2610990061)\n");
    printf("Initial program break : %p\n", start);

    int *arr = (int *)malloc(5 * sizeof(int));
    if (arr == NULL)
    {
        printf("Memory allocation failed\n");
        return 1;
    }
    for (int i = 0; i < 5; i++)
        arr[i] = (i + 1) * 10;

    printf("malloc() returned     : %p\n", (void *)arr);
    printf("Array values          :");
    for (int i = 0; i < 5; i++)
        printf(" %d", arr[i]);
    printf("\n");

    void *old = sbrk(4096);
    printf("sbrk(4096) old break  : %p\n", old);
    printf("New program break     : %p\n", sbrk(0));

    free(arr);
    printf("Memory released using free()\n");
    return 0;
}
