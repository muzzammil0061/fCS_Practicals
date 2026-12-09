#!/bin/bash
# Practical 7 (Lab 14-16): Version control - Git repository, staging, commits
# Student : Muzzammil | Roll No : 2610990061
# Install git first (if needed): sudo apt install git

git config --global user.name "Muzzammil"
git config --global user.email "muzzammil.2610990061@chitkara.edu.in"

mkdir -p p07_work && cd p07_work || exit 1
mkdir project
cd project
git init
echo "Practical file of Muzzammil" > readme.txt

git status
git add readme.txt
git commit -m "Add readme file"

echo "Chitkara University" >> readme.txt
git status --short
git add readme.txt
git commit -m "Add college name"

git log --oneline
