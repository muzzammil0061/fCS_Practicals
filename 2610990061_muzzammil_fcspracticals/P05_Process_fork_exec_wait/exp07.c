/* Practical 5 (Lab 9-10): Process creation using fork(), exec() and wait()
 * Student : Muzzammil | Roll No : 2610990061
 * Compile : gcc exp07.c -o exp07
 * Run     : ./exp07 ; echo $? ; ps -o pid,ppid,stat,comm
 */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid = fork();

    if (pid < 0)
    {
        perror("fork failed");
        exit(1);
    }
    else if (pid == 0)
    {
        printf("Child : PID = %d, Parent PID = %d\n", getpid(), getppid());
        printf("Child : replacing itself with 'date' using execlp()\n");
        execlp("date", "date", NULL);
        perror("exec failed");
        exit(1);
    }
    else
    {
        int status;
        printf("Parent: PID = %d, created child with PID = %d\n", getpid(), pid);
        wait(&status);
        printf("Parent: child finished with exit status %d\n", WEXITSTATUS(status));
        printf("Process demo by Muzzammil (2610990061)\n");
    }
    return 0;
}
