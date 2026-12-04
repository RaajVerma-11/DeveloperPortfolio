# System Profile (CO1 — Part A)

This document records the verified hardware, operating system, user, storage, and network profile of the development host where this portfolio was created. All values below were collected directly from the host environment and saved in [`command_outputs/`](./command_outputs/).

> **Environment Note:** This machine runs **Windows 11 Home Single Language** without Windows Subsystem for Linux (WSL) or Git Bash installed. Native Linux commands (`uname -a`, `lscpu`, `free -h`, `df -h`) could not be executed directly on this OS; where applicable, both the verified Windows/Node.js diagnostic output and the standard Linux equivalent are documented.

---

## 1. Host Summary Table

| Attribute | Observed Value (Host) | Evidence File | Linux Equivalent Command |
| :--- | :--- | :--- | :--- |
| **Operating System** | Windows 11 Home Single Language (`Windows_NT`, `x64`) | [`system_specs.txt`](./command_outputs/system_specs.txt) | `cat /etc/os-release` |
| **Kernel / OS Build** | `10.0.26300` (`Microsoft Windows [Version 10.0.26300.10075]`) | [`system_specs.txt`](./command_outputs/system_specs.txt) | `uname -r` / `uname -a` |
| **Hostname** | `LAPTOP-LM4LG10V` | [`identity_and_pwd.txt`](./command_outputs/identity_and_pwd.txt) | `hostname` |
| **CPU Model** | 13th Gen Intel(R) Core(TM) i7-13620H | [`system_specs.txt`](./command_outputs/system_specs.txt) | `lscpu` |
| **Logical CPUs** | 16 logical processors | [`system_specs.txt`](./command_outputs/system_specs.txt) | `nproc` |
| **RAM (Total / Free)** | `23.64 GB` total / `11.82 GB` free (at capture time) | [`system_specs.txt`](./command_outputs/system_specs.txt) | `free -h` |
| **Storage (`C:\`)** | NTFS — `651.87 GB` total, `244.72 GB` used, `407.15 GB` free | [`storage_info.txt`](./command_outputs/storage_info.txt) | `df -h` |
| **Storage (`D:\`)** | NTFS — `300.00 GB` total, `74.10 GB` used, `225.90 GB` free | [`storage_info.txt`](./command_outputs/storage_info.txt) | `df -h` |
| **Current Username** | `Raaj` (`laptop-lm4lg10v\raaj`) | [`identity_and_pwd.txt`](./command_outputs/identity_and_pwd.txt) | `whoami` |
| **Working Directory** | `C:\Users\Raaj\.gemini\antigravity\scratch\DeveloperPortfolio` | [`identity_and_pwd.txt`](./command_outputs/identity_and_pwd.txt) | `pwd` |

---

## 2. Detailed Breakdown

### Operating System & Kernel Version
- **OS Name:** Windows 11 Home Single Language
- **OS Family / Platform:** `Windows_NT` (`win32`)
- **Architecture:** `x64` (64-bit)
- **OS Release / Build:** `10.0.26300` (Full string: `Microsoft Windows [Version 10.0.26300.10075]`)
- **Linux Limitation Note:** Because Windows uses the Windows NT kernel rather than the Linux kernel, `uname` and `/proc/version` are unavailable natively. Running `uname -a` inside Ubuntu on WSL2 or a Linux VM provides the equivalent kernel release and architecture string.

### Hostname, User & Working Directory
- **Hostname:** `LAPTOP-LM4LG10V`
- **Current User:** `Raaj` (`laptop-lm4lg10v\raaj`)
- **Project Working Directory:** `C:\Users\Raaj\.gemini\antigravity\scratch\DeveloperPortfolio`

### CPU & Memory Information
- **Processor:** `13th Gen Intel(R) Core(TM) i7-13620H`
- **Logical Cores:** `16`
- **Total Physical Memory:** `23.64 GB`
- **Available Memory at Capture:** `11.82 GB`

### Storage Information
Captured via .NET `[System.IO.DriveInfo]::GetDrives()`:

| Drive | Type | Filesystem | Total (GB) | Used (GB) | Free (GB) |
| :--- | :--- | :--- | ---: | ---: | ---: |
| `C:\` | Fixed | NTFS | 651.87 | 244.72 | 407.15 |
| `D:\` | Fixed | NTFS | 300.00 | 74.10 | 225.90 |

### Network Information
Captured via Node.js `os.networkInterfaces()` in [`network_interfaces.txt`](./command_outputs/network_interfaces.txt) and `ipconfig /all`:
- **Wi-Fi:** Realtek 8852BE-VT Wireless LAN WiFi 6 PCI-E NIC (IPv4 and IPv6 addresses present on active interface; inactive virtual Wi-Fi adapters show `Media disconnected`)
- **VMware Virtual Adapters:** `VMware Network Adapter VMnet1` and `VMware Network Adapter VMnet8` (IPv4 and IPv6 present)
- **Loopback Interface:** `Loopback Pseudo-Interface 1` (`127.0.0.1/8` for IPv4, `::1/128` for IPv6)
- **ICMP Ping Note:** Running `ping -n 2 127.0.0.1` inside the restricted terminal sandbox returned `Unable to contact IP driver. General failure.` (saved in [`loopback_ping.txt`](./command_outputs/loopback_ping.txt)), which reflects sandbox socket restrictions rather than a missing loopback adapter.

### Installed Toolchain Status
Captured in [`toolchain_check.txt`](./command_outputs/toolchain_check.txt):
- **Available:** Node.js `v26.13.1`, `curl 8.23.0`, OpenSSH `OpenSSH_for_Windows_9.5p2` (`LibreSSL 3.8.2`)
- **Not Installed / Unavailable on Host:** `git`, `python`, `bash`, and `wsl.exe` (WSL is not installed)
