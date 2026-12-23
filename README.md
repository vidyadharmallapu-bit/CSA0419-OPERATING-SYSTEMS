# CSA04-192511467-Assignment1

- **Student:** M.VIDYADHAR
- **Register number:** 192511467
- **Assignment:** Operating Systems, Assignment 1
- **Compiler:** GCC 12.2.0
- **Operating system:** Ubuntu/Debian environment under WSL2, Linux kernel 6.18.33.2-microsoft-standard-WSL2
- **Exact compile commands:**
  - `gcc -std=c11 -Wall -Wextra -O2 task5_syscalls.c -o task5_syscalls`
  - `gcc -std=c11 -Wall -Wextra -O2 task6_process.c -o task6_process`

## Task 05 – System Calls

Source: `Task05/task5_syscalls.c`

Run:

```sh
cd Task05
./run_task5.sh
```

The program creates `events.log`, counts lines and bytes with `read()`, prints the result, and removes the file.

## Task 06 – Process Control

Source: `Task06/task6_process.c`

Run:

```sh
cd Task06
./run_task6.sh
```

The program uses `fork()`, `exec`, `waitpid()` and exit-status/signal macros for one successful job, one exit-status 7 job and one SIGKILL job.

## Task 07 – System Programs and OS Design

Evidence: `Task07/Task07.md`

Run Linux boot inspection:

```sh
dmesg | head -n 30
systemd-analyze
systemd-analyze blame | head -n 20
```
