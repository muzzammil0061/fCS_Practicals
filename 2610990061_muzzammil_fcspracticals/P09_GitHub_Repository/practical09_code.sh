#!/bin/bash
# Practical 9 (Lab 20-21): Create and manage a GitHub repository and
# synchronise local and remote repositories using basic Git commands
# Student : Muzzammil | Roll No : 2610990061
#
# DEMO MODE (default): a local *bare* repository stands in for GitHub so the
# script works offline. With real GitHub only the URL changes:
#     REMOTE=https://github.com/<username>/spc-lab.git bash practical09_code.sh

git config --global user.name  "Muzzammil"
git config --global user.email "muzzammil.2610990061@chitkara.edu.in"

mkdir -p p09_work && cd p09_work || exit 1

if [ -z "$REMOTE" ]; then
    git init --bare -b main remote-spc-lab.git
    REMOTE="$(pwd)/remote-spc-lab.git"
fi

echo "--- Step 1: local repository with one commit ---"
mkdir spc-lab && cd spc-lab
git init -b main
echo "Muzzammil - 2610990061" > about.txt
git add about.txt
git commit -m "First commit"

echo "--- Step 2: add remote and push ---"
git remote add origin "$REMOTE"
git branch -M main
git push -u origin main
git remote -v

echo "--- Step 3: clone to another folder ---"
cd ..
git clone "$REMOTE" spc-lab-copy

echo "--- Step 4: change, push, and pull in the clone ---"
cd spc-lab
echo "Chitkara University" >> about.txt
git add about.txt
git commit -m "Add college name"
git push
cd ../spc-lab-copy
git pull
cat about.txt
git log --oneline
