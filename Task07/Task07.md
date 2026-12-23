# Task 07 – System Programs and OS Design

## 1. Categories of system programs

| Category | Metro examples |
|---|---|
| File management | Timetable and audit-log tools |
| Status information | Sensor, train, disk, CPU and network diagnostics |
| File modification | Secure configuration editors and log rotation |
| Programming-language support | Compilers, assemblers and debuggers for certified builds |
| Program loading | Loader, package manager and signed-update mechanism |
| Communications | Radio, inter-line and control-room network utilities |
| Background services | Watchdogs, health monitoring, event logging and fail-over |

## 2. Policy and mechanism

- **CPU scheduling:** the scheduling mechanism is the dispatcher and ready queue. Policy decides whether trains receive fixed priority or time slices. Safety work should use a fixed-priority, partitioned, deadline-aware policy.
- **Memory protection:** paging/base-limit hardware is the mechanism. Policy decides whether a process may access safety, passenger or payment memory. Separate address spaces and hardware partitions enforce it.

## 3. Implementation language

- **Train-control OS:** C and a small amount of architecture-specific assembly are the practical choice. Rust can improve memory safety in modules that can be isolated and where the toolchain is certified. A safety kernel should minimize dynamic allocation and third-party code.
- **Control-room OS:** C is the base for Linux/KVM and existing infrastructure. C++ is suitable for performance-sensitive services with disciplined ownership; Rust is suitable for newer security-sensitive services when tooling and certification requirements permit.

## 4. Boot sequence

Power-on --> firmware (UEFI/BIOS) --> boot loader --> kernel decompression/loading --> kernel initialization and hardware discovery --> initramfs (if used) --> init/systemd --> network and metro services.

On Linux, `dmesg` shows firmware and kernel initialization and `systemd-analyze` shows userspace startup. A loadable kernel module is located, signature-verified, loaded into kernel address space, relocations and symbols are resolved, and its `init` routine registers device callbacks and resources. It can be removed only after references and users are released.
