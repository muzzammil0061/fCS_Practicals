#!/bin/bash
# Practical 8 (Lab 17-19): Command-line file management, directory
# navigation, file viewing and obtaining command help
# Student : Muzzammil | Roll No : 2610990061

mkdir -p p08_work && cd p08_work || exit 1

echo "--- Step 1: create directory and file ---"
mkdir records
cd records
printf "Muzzammil\n2610990061\nChitkara University\nCSE\n" > info.txt
pwd

echo "--- Step 2: viewing the file ---"
cat info.txt
head -n 2 info.txt
tail -n 2 info.txt
wc -l info.txt

echo "--- Step 3: copy, move, remove ---"
cp info.txt copy.txt
mv copy.txt data.txt
ls -l
rm data.txt
ls

echo "--- Step 4: help ---"
cp --help | head -n 4
help pwd
