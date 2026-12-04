# System Documentation & Technical Report (CO1 — Part C)

**Project:** Beginner Developer Ecosystem Portfolio  
**Module:** CO1 — Linux Commands and System Documentation  
**Host Machine:** `LAPTOP-LM4LG10V` (Windows 11 Home Single Language, x64)  
**Author:** Raaj Verma (`Raaj` on local workstation)

---

## 1. Executive Summary

This technical report documents the hardware configuration, operating system environment, developer toolchain audit, and command-line workflows for the host workstation used to develop the `DeveloperPortfolio` capstone.

During environment inspection, the host was verified as **Windows 11 Home Single Language (Build `10.0.26300.10075`, x64)** running on a **13th Gen Intel Core i7-13620H** processor with **23.64 GB RAM** and two NTFS drives (`C:\` and `D:\`). Native Linux tools (`bash`, `wsl.exe`) as well as `git` and `python` are not yet installed on this host. Accordingly, all host diagnostics were executed honestly using native Windows/Node.js tools, saved verbatim in [`command_outputs/`](./command_outputs/), and paired with their standard Linux counterparts in [`linux_commands.md`](./linux_commands.md).

---

## 2. Environment Audit Methodology

To comply with strict technical documentation standards (never fabricating outputs or concealing environment constraints), inspection was performed in two phases:

1. **Identity, Hardware, Storage, and Network Verification:** Collected live host telemetry using `whoami`, `hostname`, `cmd /c ver`, PowerShell `[System.IO.DriveInfo]::GetDrives()`, `Get-Process`, and Node.js `os.networkInterfaces()` / `os` module queries.
2. **Developer Toolchain Audit:** Checked PATH and standard installation directories for `git`, `python`, `bash`, `wsl.exe`, `node`, `curl.exe`, and `ssh`.

All raw outputs are preserved without modification inside [`Linux/command_outputs/`](./command_outputs/):

| Output File | What It Verifies |
| :--- | :--- |
| [`identity_and_pwd.txt`](./command_outputs/identity_and_pwd.txt) | Current user (`laptop-lm4lg10v\raaj`), hostname (`LAPTOP-LM4LG10V`), working directory |
| [`system_specs.txt`](./command_outputs/system_specs.txt) | Windows 11 version/build, CPU model, 16 logical CPUs, 23.64 GB total / 11.82 GB free RAM |
| [`storage_info.txt`](./command_outputs/storage_info.txt) | `C:\` (651.87 GB total / 407.15 GB free) and `D:\` (300 GB total / 225.9 GB free) NTFS drives |
| [`network_interfaces.txt`](./command_outputs/network_interfaces.txt) | Active Wi-Fi, VMware virtual adapters (`VMnet1`, `VMnet8`), and loopback (`127.0.0.1/8`, `::1/128`) |
| [`processes_sample.txt`](./command_outputs/processes_sample.txt) | Sample active PowerShell session process memory footprint |
| [`directory_listing.txt`](./command_outputs/directory_listing.txt) | Top-level `DeveloperPortfolio` folder listing |
| [`loopback_ping.txt`](./command_outputs/loopback_ping.txt) | Observed ICMP restriction (`Unable to contact IP driver. General failure.`) in sandboxed terminal |
| [`toolchain_check.txt`](./command_outputs/toolchain_check.txt) | Installed (`node v26.13.1`, `curl 8.23.0`, `OpenSSH 9.5p2`) vs. missing (`git`, `python`, `bash`, `wsl`) |

---

## 3. Cross-Platform Mapping (Windows Host vs. Linux Target)

Understanding how Windows administrative commands map to Linux equivalents is essential for full-stack and cloud development:

| Task | Windows Host Command Used | Linux / WSL2 Equivalent | Notes |
| :--- | :--- | :--- | :--- |
| Show current user | `whoami` | `whoami` / `id` | Returns `DOMAIN\user` on Windows vs. `username` on Linux |
| Print hostname | `hostname` | `hostname` | Identical command name |
| Print working directory | `(Get-Location).Path` | `pwd` | Backslashes (`\`) on Windows vs. forward slashes (`/`) on Linux |
| Check OS & kernel | `cmd /c ver` | `uname -a` | Windows NT build vs. Linux kernel release |
| Inspect CPU & RAM | Node.js `os.cpus()` / `os.totalmem()` | `lscpu`, `free -h` | Linux exposes `/proc/cpuinfo` and `/proc/meminfo` |
| Inspect disk space | `[System.IO.DriveInfo]::GetDrives()` | `df -h` | Drive letters (`C:\`, `D:\`) vs. mount points (`/`, `/home`) |
| List directory contents | `Get-ChildItem` | `ls -la` | Linux permissions (`rwxr-xr-x`) vs. Windows ACLs |
| Inspect network adapters | `ipconfig /all` / `os.networkInterfaces()` | `ip addr show` | `ip` replaces legacy `ifconfig` on modern Linux |

---

## 4. Terminal Evidence & Screenshot Guidance

Because this environment does not currently have WSL2 or a Linux terminal running, native Linux screenshots must be captured manually after installing WSL2 (`wsl --install`) or Git Bash, or by using a Linux VM (note that VMware Workstation is present in `Program Files (x86)` on this host).

### Recommended Terminal Evidence to Capture in `Screenshots/Linux/`
1. **`01_system_info_linux.png`** — Terminal running `uname -a && cat /etc/os-release && lscpu | head -n 15 && free -h && df -h`.
2. **`02_file_and_permissions.png`** — Terminal running `pwd`, `ls -la`, `mkdir`, `touch`, `chmod +x`, and `ls -l` showing executable bits.
3. **`03_process_and_search.png`** — Terminal running `ps aux | head -n 10`, `find . -maxdepth 2`, and `grep -rn`.
4. **`04_networking_check.png`** — Terminal running `ip addr show` (or `ip -br addr`) and `ping -c 2 127.0.0.1`.

See [`../Screenshots/SCREENSHOT_CHECKLIST.md`](../Screenshots/SCREENSHOT_CHECKLIST.md) for the complete submission screenshot checklist.

---

## 5. Findings & Next Steps

1. **System Capacity:** The workstation has ample compute (`16` logical cores, `23.64 GB` RAM) and disk headroom (`633+ GB` combined free space across `C:\` and `D:\`) to run WSL2, Docker, or a Linux VM smoothly.
2. **Missing Developer Binaries:** Install **Git for Windows** (which also includes **Git Bash**), **Python 3.12+**, and optionally **Ubuntu on WSL2** (`wsl --install`) so all Linux commands, Bash scripts (`ShellScripts/`), and Python scripts (`API/`) can run natively on this laptop.
