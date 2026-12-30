
# Experiment 4: CPU Scheduling Algorithms

# Process ID, Arrival Time, Burst Time, Priority
# Lower priority number means higher priority.

processes = [
    ["P1", 0, 5, 2],
    ["P2", 1, 3, 3],
    ["P3", 2, 8, 1],
    ["P4", 3, 6, 4]
]


# Common function to display results
def display(name, completion):
    print("\n" + name)
    print("PID\tAT\tBT\tPR\tCT\tWT\tTAT")

    total_wt = 0
    total_tat = 0

    for p in processes:
        pid, at, bt, pr = p

        ct = completion[pid]
        tat = ct - at
        wt = tat - bt

        total_wt += wt
        total_tat += tat

        print(pid, at, bt, pr, ct, wt, tat, sep="\t")

    n = len(processes)
    print("Average WT:", total_wt / n)
    print("Average TAT:", total_tat / n)


# 1. First-Come, First-Served
def fcfs():
    time = 0
    completion = {}

    pending = sorted(processes, key=lambda p: p[1])

    for p in pending:
        time = max(time, p[1])
        time += p[2]
        completion[p[0]] = time

    display("FCFS", completion)


# 2. Shortest Job First (Non-preemptive)
def sjf():
    time = 0
    completion = {}
    pending = processes.copy()

    while pending:
        ready = [p for p in pending if p[1] <= time]

        if not ready:
            time = min(p[1] for p in pending)
            continue

        p = min(ready, key=lambda p: (p[2], p[1]))

        time += p[2]
        completion[p[0]] = time
        pending.remove(p)

    display("SJF", completion)


# 3. Round Robin
def round_robin(quantum):
    time = 0
    completion = {}
    remaining = {p[0]: p[2] for p in processes}
    pending = sorted(processes, key=lambda p: p[1])
    queue = []

    while pending or queue:

        while pending and pending[0][1] <= time:
            queue.append(pending.pop(0))

        if not queue:
            time = pending[0][1]
            continue

        p = queue.pop(0)
        pid = p[0]

        duration = min(quantum, remaining[pid])
        time += duration
        remaining[pid] -= duration

        while pending and pending[0][1] <= time:
            queue.append(pending.pop(0))

        if remaining[pid] == 0:
            completion[pid] = time
        else:
            queue.append(p)

    display("Round Robin", completion)


# 4. Priority Scheduling (Non-preemptive)
def priority_scheduling():
    time = 0
    completion = {}
    pending = processes.copy()

    while pending:
        ready = [p for p in pending if p[1] <= time]

        if not ready:
            time = min(p[1] for p in pending)
            continue

        p = min(ready, key=lambda p: (p[3], p[1]))

        time += p[2]
        completion[p[0]] = time
        pending.remove(p)

    display("Priority Scheduling", completion)


# Execute all four algorithms
import sys

if len(sys.argv) > 1:
    choice = sys.argv[1]

    if choice == "1":
        fcfs()
    elif choice == "2":
        sjf()
    elif choice == "3":
        round_robin(2)
    elif choice == "4":
        priority_scheduling()
    else:
        print("Invalid choice")
        