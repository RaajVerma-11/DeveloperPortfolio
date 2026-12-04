# Linux Commands Reference & Documentation (CO1 — Part B)

This guide documents **24 essential Linux commands** across all 10 core administration and developer categories.

> **Execution Note:** Because this capstone was prepared on a **Windows 11** host without WSL or Bash installed (verified in [`command_outputs/toolchain_check.txt`](./command_outputs/toolchain_check.txt)), native Linux binaries could not be run directly in this terminal. Where a Windows PowerShell/CMD equivalent was executed on the host, the genuine output file in [`command_outputs/`](./command_outputs/) is linked. For Linux-only commands, the standard syntax, realistic example, and exact output explanation are provided for execution on Ubuntu/Linux or WSL2.

---

## Category Summary

| # | Category | Commands Covered |
| :--- | :--- | :--- |
| 1 | File & Directory Management | `ls`, `mkdir`, `touch`, `cp`, `mv`, `rm`, `cat` |
| 2 | Navigation | `pwd`, `cd` |
| 3 | File Permissions | `chmod`, `chown` |
| 4 | User Information | `whoami`, `id` |
| 5 | Process Management | `ps`, `kill` |
| 6 | System Monitoring | `uname`, `top`, `free` |
| 7 | Networking | `ip`, `ping`, `curl` |
| 8 | Package Management | `apt` |
| 9 | File Searching | `find`, `grep` |
| 10 | Disk Management | `df`, `du` |

---

## 1. File and Directory Management

### 1. `ls`
- **Syntax:** `ls [OPTIONS] [PATH]`
- **Purpose:** Lists files and directories inside the current or specified directory.
- **Example:**
  ```bash
  ls -la
  ```
- **Explanation of Output:** With `-l` (long format) and `-a` (include hidden dotfiles like `.gitignore`), each line displays file type and permissions (e.g., `drwxr-xr-x`), link count, owner, group, size in bytes, modification timestamp, and entry name. On this Windows host, the equivalent PowerShell directory listing is saved in [`directory_listing.txt`](./command_outputs/directory_listing.txt).

### 2. `mkdir`
- **Syntax:** `mkdir [OPTIONS] DIRECTORY...`
- **Purpose:** Creates one or more new directories.
- **Example:**
  ```bash
  mkdir -p DeveloperPortfolio/Linux/command_outputs
  ```
- **Explanation of Output:** Succeeds silently (exit code `0`) when directories are created. The `-p` flag creates any missing parent directories and avoids errors if the folder already exists.

### 3. `touch`
- **Syntax:** `touch [OPTIONS] FILE...`
- **Purpose:** Creates an empty file if it does not exist, or updates the access/modification timestamp of an existing file.
- **Example:**
  ```bash
  touch notes.txt
  ```
- **Explanation of Output:** Produces no stdout output on success; running `ls -l notes.txt` afterward shows a 0-byte file with the current timestamp.

### 4. `cp`
- **Syntax:** `cp [OPTIONS] SOURCE DESTINATION`
- **Purpose:** Copies files or directories from one location to another.
- **Example:**
  ```bash
  cp -r ShellScripts/ ShellScripts_backup/
  ```
- **Explanation of Output:** Copies files silently unless `-v` (verbose) is passed. The `-r` flag enables recursive copying for directories.

### 5. `mv`
- **Syntax:** `mv [OPTIONS] SOURCE DESTINATION`
- **Purpose:** Moves or renames files and directories.
- **Example:**
  ```bash
  mv draft_notes.md README.md
  ```
- **Explanation of Output:** Renames `draft_notes.md` to `README.md` with exit code `0` and no stdout output unless `-v` is supplied.

### 6. `rm`
- **Syntax:** `rm [OPTIONS] FILE...`
- **Purpose:** Permanently deletes files or directories (there is no Recycle Bin on the Linux CLI).
- **Example:**
  ```bash
  rm -i temp_file.txt
  ```
- **Explanation of Output:** With `-i`, prompts `rm: remove regular empty file 'temp_file.txt'?` and waits for `y` or `n` confirmation before deleting.

### 7. `cat`
- **Syntax:** `cat [OPTIONS] FILE...`
- **Purpose:** Reads and prints file contents sequentially to standard output, or concatenates multiple files.
- **Example:**
  ```bash
  cat API/requirements.txt
  ```
- **Explanation of Output:** Prints every line of `API/requirements.txt` directly in the terminal.

---

## 2. Navigation

### 8. `pwd`
- **Syntax:** `pwd [OPTIONS]`
- **Purpose:** Prints the absolute path of the current working directory.
- **Example:**
  ```bash
  pwd
  ```
- **Explanation of Output:** Outputs a single line such as `/home/raaj/DeveloperPortfolio`. On this Windows host, `(Get-Location).Path` produced `C:\Users\Raaj\.gemini\antigravity\scratch\DeveloperPortfolio` in [`identity_and_pwd.txt`](./command_outputs/identity_and_pwd.txt).

### 9. `cd`
- **Syntax:** `cd [DIRECTORY]`
- **Purpose:** Changes the shell's current working directory.
- **Example:**
  ```bash
  cd ../Portfolio
  ```
- **Explanation of Output:** Produces no text output on success; the shell prompt updates to reflect the new directory (`..` moves one level up).

---

## 3. File Permissions

### 10. `chmod`
- **Syntax:** `chmod [OPTIONS] MODE FILE...`
- **Purpose:** Modifies read (`r`/4), write (`w`/2), and execute (`x`/1) permissions for owner, group, and others.
- **Example:**
  ```bash
  chmod +x ShellScripts/system_info.sh
  ```
- **Explanation of Output:** Adds execute permission (`x`) so the script can be run directly via `./ShellScripts/system_info.sh`. Running `chmod 755` grants `rwx` to owner and `r-x` to group and others.

### 11. `chown`
- **Syntax:** `chown [OPTIONS] OWNER[:GROUP] FILE...`
- **Purpose:** Changes the user and/or group ownership of a file or directory.
- **Example:**
  ```bash
  sudo chown raaj:raaj backup.tar.gz
  ```
- **Explanation of Output:** Transfers ownership to user `raaj` and group `raaj`. Succeeds silently; `ls -l backup.tar.gz` reflects the new owner columns.

---

## 4. User Information

### 12. `whoami`
- **Syntax:** `whoami`
- **Purpose:** Prints the effective username of the current logged-in user.
- **Example:**
  ```bash
  whoami
  ```
- **Explanation of Output:** Outputs a single username string. On this Windows host, `whoami` returned `laptop-lm4lg10v\raaj` ([`identity_and_pwd.txt`](./command_outputs/identity_and_pwd.txt)).

### 13. `id`
- **Syntax:** `id [OPTIONS] [USER]`
- **Purpose:** Displays the numeric User ID (`uid`), primary Group ID (`gid`), and supplementary group memberships.
- **Example:**
  ```bash
  id
  ```
- **Explanation of Output:** Prints a structured line like `uid=1000(raaj) gid=1000(raaj) groups=1000(raaj),27(sudo)`, showing whether the account belongs to administrative groups like `sudo` or `docker`.

---

## 5. Process Management

### 14. `ps`
- **Syntax:** `ps [OPTIONS]`
- **Purpose:** Captures a snapshot of currently running processes.
- **Example:**
  ```bash
  ps aux
  ```
- **Explanation of Output:** Lists all users' processes (`a`), including process owner (`u`), and processes without a controlling terminal (`x`). Key columns are `USER`, `PID`, `%CPU`, `%MEM`, `STAT` (process state), and `COMMAND`. A Windows PowerShell equivalent (`Get-Process`) is recorded in [`processes_sample.txt`](./command_outputs/processes_sample.txt).

### 15. `kill`
- **Syntax:** `kill [-SIGNAL] PID...`
- **Purpose:** Sends a signal (default `SIGTERM` / `15`) to terminate or control a process by its Process ID (`PID`).
- **Example:**
  ```bash
  kill -15 4821
  ```
- **Explanation of Output:** Requests graceful shutdown of process `4821`. Produces no output on success; returns `No such process` if the PID does not exist. Use `-9` (`SIGKILL`) only when a process is unresponsive.

---

## 6. System Monitoring

### 16. `uname`
- **Syntax:** `uname [OPTIONS]`
- **Purpose:** Prints kernel and operating system architecture details.
- **Example:**
  ```bash
  uname -a
  ```
- **Explanation of Output:** Prints kernel name, hostname, kernel release, kernel version, machine hardware (`x86_64`), and OS (`GNU/Linux`). On this Windows host, equivalent OS/build details are recorded in [`system_specs.txt`](./command_outputs/system_specs.txt).

### 17. `top`
- **Syntax:** `top [OPTIONS]`
- **Purpose:** Displays a live, continuously updating view of CPU load, memory usage, and top resource-consuming processes.
- **Example:**
  ```bash
  top -n 1 -b
  ```
- **Explanation of Output:** Shows system uptime, load averages (1, 5, 15 minutes), total tasks, CPU percentage breakdown (`us`, `sy`, `id`), KiB/MiB RAM and swap usage, followed by a sorted process table. Adding `-n 1 -b` prints one batch snapshot and exits.

### 18. `free`
- **Syntax:** `free [OPTIONS]`
- **Purpose:** Reports total, used, free, and available physical RAM and swap memory.
- **Example:**
  ```bash
  free -h
  ```
- **Explanation of Output:** The `-h` (human-readable) flag displays units in `Gi` or `Mi`. The `available` column indicates how much memory is ready for new applications without swapping. Host memory (`23.64 GB` total / `11.82 GB` free) is captured in [`system_specs.txt`](./command_outputs/system_specs.txt).

---

## 7. Networking

### 19. `ip`
- **Syntax:** `ip [OPTIONS] OBJECT COMMAND`
- **Purpose:** Inspects and configures network interfaces, IP addresses, and routing tables (replaces legacy `ifconfig`).
- **Example:**
  ```bash
  ip addr show
  ```
- **Explanation of Output:** Lists every network interface (`lo`, `eth0`, `wlan0`), link state (`UP`/`DOWN`), MAC address (`link/ether`), and assigned IPv4 (`inet`) and IPv6 (`inet6`) addresses. Host interface details are saved in [`network_interfaces.txt`](./command_outputs/network_interfaces.txt).

### 20. `ping`
- **Syntax:** `ping [OPTIONS] DESTINATION`
- **Purpose:** Tests basic IP reachability and measures round-trip latency using ICMP Echo Request/Reply packets.
- **Example:**
  ```bash
  ping -c 4 127.0.0.1
  ```
- **Explanation of Output:** Sends 4 packets (`-c 4` on Linux; `-n 4` on Windows) and summarizes packet loss percentage and min/avg/max latency in milliseconds. Note: in this Windows sandbox, ICMP sockets are restricted (`Unable to contact IP driver. General failure.` in [`loopback_ping.txt`](./command_outputs/loopback_ping.txt)).

### 21. `curl`
- **Syntax:** `curl [OPTIONS] URL`
- **Purpose:** Transfers data over HTTP, HTTPS, and other protocols—essential for testing REST APIs from the terminal.
- **Example:**
  ```bash
  curl -i https://jsonplaceholder.typicode.com/posts/1
  ```
- **Explanation of Output:** With `-i`, displays HTTP status code (`HTTP/2 200`), response headers (`content-type: application/json`), and the JSON response body. `curl 8.23.0` is installed on this host ([`toolchain_check.txt`](./command_outputs/toolchain_check.txt)).

---

## 8. Package Management

### 22. `apt`
- **Syntax:** `sudo apt [update | upgrade | install PACKAGE | remove PACKAGE]`
- **Purpose:** Manages software packages and dependencies on Debian/Ubuntu Linux distributions.
- **Example:**
  ```bash
  sudo apt update && sudo apt install -y python3-pip git
  ```
- **Explanation of Output:** `apt update` refreshes the local package index from configured repositories; `apt install` resolves dependencies, downloads `.deb` archives, and unpacks binaries. Not available natively on Windows (Windows uses `winget` instead).

---

## 9. File Searching

### 23. `find`
- **Syntax:** `find [PATH] [EXPRESSION]`
- **Purpose:** Recursively searches a directory tree by filename, extension, size, permissions, or modification time.
- **Example:**
  ```bash
  find . -type f -name "*.sh"
  ```
- **Explanation of Output:** Prints the relative path of every regular file (`-type f`) ending in `.sh` starting from the current directory (`.`).

### 24. `grep`
- **Syntax:** `grep [OPTIONS] PATTERN [FILE...]`
- **Purpose:** Searches inside text files or command streams for lines matching a literal string or regular expression.
- **Example:**
  ```bash
  grep -rn "requests" API/
  ```
- **Explanation of Output:** Searches recursively (`-r`) with line numbers (`-n`) inside `API/`, printing `filename:line_number:matching_line` for every occurrence of `requests`.

---

## 10. Disk Management

### 25. `df`
- **Syntax:** `df [OPTIONS] [FILE]`
- **Purpose:** Reports filesystem disk space usage across mounted partitions.
- **Example:**
  ```bash
  df -h
  ```
- **Explanation of Output:** Prints columns `Filesystem`, `Size`, `Used`, `Avail`, `Use%`, and `Mounted on` in human-readable units (`G`/`M`). Equivalent Windows drive statistics (`C:\` and `D:\`) are stored in [`storage_info.txt`](./command_outputs/storage_info.txt).

### 26. `du`
- **Syntax:** `du [OPTIONS] [PATH...]`
- **Purpose:** Estimates disk space consumed by specific directories and files.
- **Example:**
  ```bash
  du -sh */
  ```
- **Explanation of Output:** With `-s` (summary) and `-h` (human-readable), displays the total size of each first-level subdirectory (e.g., `12K API/`, `24K Linux/`), making it easy to locate large folders.
