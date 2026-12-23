#!/bin/sh
set -eu

gcc -std=c11 -Wall -Wextra -O2 task5_syscalls.c -o task5_syscalls

./task5_syscalls | tee task5_output.txt

strace -c -o task5_strace_count.txt ./task5_syscalls
strace -e trace=read,write,openat -o task5_strace_trace.txt ./task5_syscalls

cat task5_strace_count.txt
cat task5_strace_trace.txt

sed 's/char buf\[64\]/char buf[8]/' task5_syscalls.c > task5_8.c
sed 's/char buf\[64\]/char buf[4096]/' task5_syscalls.c > task5_4096.c
gcc -std=c11 -Wall -Wextra -O2 task5_8.c -o task5_8
gcc -std=c11 -Wall -Wextra -O2 task5_4096.c -o task5_4096
./task5_8 | tee task5_output_8.txt
./task5_4096 | tee task5_output_4096.txt

strace -c -o task5_strace_count_8.txt ./task5_8
strace -c -o task5_strace_count_4096.txt ./task5_4096
