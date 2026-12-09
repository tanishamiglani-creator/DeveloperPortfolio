# System Hardware & Linux Environment Documentation

**Student Name:** Tanisha Miglani  
**Institution:** K.R. Mangalam University  
**Host Machine:** DESKTOP-9VBBF1S (WSL2 Environment)

---

## 1. Hardware Specifications

| Component | Specification |
| :--- | :--- |
| **Architecture** | `x86_64` (64-bit) |
| **Processor (CPU)** | Intel(R) Core(TM) i5-5300U CPU @ 2.30GHz |
| **Logical Cores / Threads** | 4 CPUs (NUMA node0: `0-3`) |
| **Allocated RAM (WSL2)** | 5.6 GiB |
| **Swap Memory** | 2.0 GiB |
| **Primary Virtual Disk** | 1 TB (`/dev/sdd`) |

---

## 2. Operating System & Kernel Details

| Parameter | Value |
| :--- | :--- |
| **Distribution** | Ubuntu 26.04.1 LTS (Resolute) |
| **Kernel Version** | `6.18.40.1-microsoft-standard-WSL2` |
| **Environment Type** | Windows Subsystem for Linux 2 (WSL2) |

---

## 3. Diagnostic Commands Used

1. **`uname -a` & `lsb_release -a`**: Displays Linux kernel version, system architecture, and Ubuntu distribution release details.
2. **`lscpu`**: Retrieves CPU architecture, vendor ID, model name (`Intel Core i5-5300U`), clock speed, and core count.
3. **`free -h`**: Reports total, used, and available physical RAM and swap memory in human-readable units.
4. **`df -h` & `lsblk`**: Inspects mounted filesystem disk usage and block storage devices.
5. **`uptime` & `ps aux --sort=-%mem`**: Monitors system load averages and identifies top memory-consuming processes.
