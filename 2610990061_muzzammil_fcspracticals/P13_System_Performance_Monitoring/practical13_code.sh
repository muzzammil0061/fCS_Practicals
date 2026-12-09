#!/bin/bash
# Practical 13 (Lab 29-30): System performance monitoring using
# top, htop, vmstat, iostat and free
# Student : Muzzammil | Roll No : 2610990061
#
# Usage: bash practical13_code.sh
#        SETUP=1 bash practical13_code.sh   -> installs htop & sysstat first

if [ "$SETUP" = "1" ]; then
    sudo apt install htop sysstat -y
fi

echo "--- Step 1: running processes (snapshot of top; interactive: run 'top', 'htop', q to quit) ---"
top -b -n 1 | head -n 15
# htop            # interactive

echo "--- Step 2: memory usage ---"
free -h

echo "--- Step 3: virtual memory / CPU statistics, every second, 3 times ---"
vmstat 1 3

echo "--- Step 4: disk activity ---"
iostat
df -h
