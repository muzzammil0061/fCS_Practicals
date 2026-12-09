#!/bin/bash
# Practical 2 (Lab 3-4): Basic Linux commands - navigation (ls, cd),
# file manipulation (cp, mv, rm), viewing (cat, less), whereis
# Student : Muzzammil | Roll No : 2610990061

mkdir -p p02_work && cd p02_work || exit 1

echo "--- Step 1: create practice directory and files ---"
mkdir -p practice
cd practice
echo "Name: Muzzammil" > student.txt
echo "Roll No: 2610990061" >> student.txt
echo "College: Chitkara University" >> student.txt

echo "--- Step 2: ls with options ---"
ls -l          # long listing
ls -a          # include hidden files

echo "--- Step 3: viewing the file ---"
cat student.txt
# less student.txt      # interactive pager (press q to quit)
less -F student.txt     # -F: exits automatically for short files

echo "--- Step 4: copy, rename, delete ---"
cp student.txt backup.txt
mv backup.txt details.txt
ls
yes | rm -i details.txt     # rm -i asks for confirmation (answered 'y' here)
ls

echo "--- Step 5: locate a command ---"
whereis ls
