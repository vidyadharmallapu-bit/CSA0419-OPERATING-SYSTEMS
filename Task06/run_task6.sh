#!/bin/sh
set -eu

gcc -std=c11 -Wall -Wextra -O2 task6_process.c -o task6_process
./task6_process | tee task6_output.txt
