#!/bin/bash
# Practical 3 (Lab 5-6): Directory-oriented commands cd, pwd, mkdir, rmdir
# Student : Muzzammil | Roll No : 2610990061

mkdir -p p03_work && cd p03_work || exit 1

echo "--- Step 1: current directory ---"
pwd

echo "--- Step 2: create a directory tree (-p parents, -v verbose) ---"
mkdir -pv college/cse/semester1

echo "--- Step 3: move into the tree and back ---"
cd college/cse/semester1
pwd
cd ../..
pwd

echo "--- Step 4: remove directories ---"
cd ..
rmdir -v college/cse/semester1
rmdir -pv college/cse

echo "--- Step 5: confirm the tree is removed ---"
ls
