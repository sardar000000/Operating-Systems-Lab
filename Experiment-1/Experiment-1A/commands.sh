#!/bin/bash

# EXPERIMENT 1A - BASIC LINUX COMMANDS

# 1. Directory navigation
mkdir -p notes backup
cd notes
pwd
cd ..
ls
cd /
pwd
cd "$HOME/os-lab/s3/Experiment-1"

# 2. File creation and writing
touch notes/a.txt
printf "Linux\nShell\nOS\n" > notes/a.txt

# 3. Copy and rename files
cp notes/a.txt backup/a.txt
mv notes/a.txt notes/report.txt
ls -l notes backup

# 4. Remove directory and file
mkdir empty
rmdir empty
rm -i backup/a.txt

# 5. Read file contents
cat notes/report.txt
more notes/report.txt
head -n 2 notes/report.txt
tail -n 1 notes/report.txt
