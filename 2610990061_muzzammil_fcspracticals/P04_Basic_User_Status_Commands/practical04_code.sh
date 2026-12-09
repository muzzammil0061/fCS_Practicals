#!/bin/bash
# Practical 4 (Lab 7-8): Basic and user status commands
# su, sudo, man, help, history, who, whoami, id, uname, uptime, free,
# tty, cal, date, hostname, reboot, clear
# Student : Muzzammil | Roll No : 2610990061
#
# Usage: bash practical04_code.sh
#        PRIV=1 bash practical04_code.sh   -> also runs sudo / su / reboot
#                                             (reboot restarts the machine!)

echo "--- Step 1: user details ---"
whoami
id
who
tty

echo "--- Step 2: system details ---"
uname -a
hostname
uptime -p

echo "--- Step 3: memory, calendar, date ---"
# cal needs:  sudo apt install ncal
free -h
cal
date

echo "--- Step 4: help and history ---"
help cd | head -n 3
man ls | head -n 10          # 'man ls' alone opens the manual; q to quit
history | tail -n 3          # (history is empty inside a script; works in a terminal)
echo "(run 'history' directly in the terminal to see typed commands)"

echo "--- Step 5: privilege and system control ---"
if [ "$PRIV" = "1" ]; then
    su - username            # replace 'username' with a real user
    sudo apt update
    clear
    reboot                   # restarts the system - run last
else
    echo "Skipped (set PRIV=1 to run su / sudo / clear / reboot)."
fi
