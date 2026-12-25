
#!/bin/bash

echo "===== EXPERIMENT 2B: PROCESS MANAGEMENT ====="

# Display running processes
echo "===== PROCESS LIST ====="
ps

echo "===== FULL PROCESS LIST ====="
ps -f

# Start a background process
echo "===== BACKGROUND PROCESS ====="
sleep 120 &
jobpid=$!

echo "Process ID: $jobpid"

# Display process information
ps -p "$jobpid"

# Display background jobs
jobs -l

# Bring process to foreground
echo "Use: fg %1"
echo "Press Ctrl+Z to suspend the foreground process."

# Continue the stopped process in background
echo "Use: bg %1"

# Terminate the process created by this experiment
echo "Use: kill $jobpid"
echo "Use: wait $jobpid"

echo "===== EXPERIMENT 2B COMMANDS COMPLETED ====="
