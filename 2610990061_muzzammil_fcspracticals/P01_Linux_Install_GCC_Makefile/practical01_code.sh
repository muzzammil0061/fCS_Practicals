#!/bin/bash
# =====================================================================
# Practical 1 (Lab 1-2)
# a) Installation, configuration & customisation of Linux
# b) Introduction to GCC compiler: basics, compilation, execution
# c) Time stamping, automating execution using makefile
# Student : Muzzammil | Roll No : 2610990061 | Chitkara University
#
# Usage : bash practical01_code.sh          (safe: only runs the demos)
#         SETUP=1 bash practical01_code.sh  (also runs apt/hostname setup;
#                                            needs sudo + internet)
# =====================================================================

WORK=./p01_work
mkdir -p "$WORK" && cd "$WORK" || exit 1

echo "=============== PART A: Configuration & Customisation ==============="
if [ "$SETUP" = "1" ]; then
    sudo apt update
    sudo apt upgrade -y
    sudo apt install build-essential -y
    sudo hostnamectl set-hostname chitkara-lab
    echo "alias ll='ls -l'" >> ~/.bashrc
    source ~/.bashrc
fi
echo "--- Distribution details ---"
cat /etc/os-release | head -n 4
echo "--- Kernel version and architecture ---"
uname -srm
echo "--- GCC version ---"
gcc --version | head -n 1

echo
echo "=============== PART B: GCC basics (exp02.c) ==============="
cat > exp02.c <<'CEOF'
#include <stdio.h>
int main()
{
    // Student details used as test data
    printf("Hello, World!\n");
    printf("Name    : Muzzammil\n");
    printf("Roll No : 2610990061\n");
    printf("College : Chitkara University\n");
    return 0;
}
CEOF

gcc -Wall exp02.c -o exp02        # compile with warnings
./exp02                            # run
echo "Exit status: $?"
gcc -E exp02.c -o exp02.i          # preprocessing only
gcc -S exp02.c -o exp02.s          # compile to assembly
gcc -c exp02.c -o exp02.o          # assemble to object file
ls
file exp02
size exp02
head -n 8 exp02.s

echo
echo "=============== PART C: Time stamping + makefile ==============="
cat > stamp.c <<'CEOF'
#include <stdio.h>
#include <time.h>
int main()
{
    time_t now = time(NULL);
    printf("Program by Muzzammil (2610990061)\n");
    printf("Executed on: %s", ctime(&now));
    return 0;
}
CEOF

# Makefile (command lines must start with a TAB)
printf 'CC = gcc\nCFLAGS = -Wall\n\nall: stamp\n\nstamp: stamp.c\n\t$(CC) $(CFLAGS) -o stamp stamp.c\n\nclean:\n\trm -f stamp\n' > Makefile

echo "--- Makefile content ---"
cat Makefile
echo "--- make (first build) ---"
make
./stamp
echo "--- make again (nothing to do: stamp.c unchanged) ---"
make
echo "--- touch stamp.c -> forces rebuild ---"
sleep 1
touch stamp.c
make
./stamp
echo "--- modification time stamps ---"
ls -l --time-style=long-iso
