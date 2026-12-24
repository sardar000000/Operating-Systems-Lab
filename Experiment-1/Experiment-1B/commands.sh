#!/bin/bash

# EXPERIMENT 1B - LINUX COMMANDS

# 1. Basic Linux commands
date
cal
who
whoami
echo "Hello OS"
history

# 2. File counting and searching
wc -l notes/report.txt
sort notes/report.txt
grep -n Shell notes/report.txt
find . -name "*.txt"

# 3. Input and output redirection
date > log.txt
echo "Session 1 Completed" >> log.txt
cat log.txt
wc -l < log.txt

# 4. Pipes and error redirection
grep -n Shell notes/report.txt | wc -l
ls missing-file.txt 2> error.txt
cat error.txt
