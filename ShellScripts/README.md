# Shell Scripts Automation Guide (CO2)

This directory contains three modular, error-checked Bash automation scripts written for Linux and Unix-like shells (including Ubuntu/WSL2 and Git Bash).

---

## Scripts Overview

| Script | Purpose | Key Features |
| :--- | :--- | :--- |
| [`system_info.sh`](./system_info.sh) | System status summary | Reports OS/kernel, current user, hostname, timestamp, disk usage (`df -h`), and memory (`free -h` / `/proc/meminfo`). |
| [`backup.sh`](./backup.sh) | Safe timestamped backups | Accepts CLI arg or interactive input, validates source directory, prevents recursive self-backup, generates `<name>_backup_YYYYMMDD_HHMMSS`. |
| [`file_organizer.sh`](./file_organizer.sh) | Extension-based file sorting | Creates folders by lowercase extension, places extensionless files into `no_extension/`, and renames collisions instead of overwriting. |

---

## Prerequisites & Making Scripts Executable (Linux / WSL2)

Before running the scripts on Linux, grant execute permissions (`+x`):

```bash
cd ShellScripts
chmod +x system_info.sh backup.sh file_organizer.sh
```

Verify syntax without executing using Bash's `-n` check:

```bash
bash -n system_info.sh
bash -n backup.sh
bash -n file_organizer.sh
```

---

## How to Run Each Script

### 1. `system_info.sh`
Displays a complete diagnostic snapshot of the machine.

```bash
./system_info.sh
```

To save the genuine output into `outputs/`:
```bash
./system_info.sh | tee outputs/system_info_output.txt
```

---

### 2. `backup.sh`
Creates a timestamped backup copy of any directory.

```bash
# Syntax
./backup.sh <source_directory> [backup_parent_directory]

# Example with safe temporary test data
mkdir -p /tmp/demo_source
echo "hello capstone" > /tmp/demo_source/sample.txt
./backup.sh /tmp/demo_source ./outputs/test_backups | tee outputs/backup_output.txt

# Test error handling with an invalid path
./backup.sh /tmp/non_existent_folder
```

---

### 3. `file_organizer.sh`
Sorts all regular files in a folder into subdirectories by extension without overwriting existing files.

```bash
# Syntax
./file_organizer.sh [target_directory]

# Example with safe temporary test data
mkdir -p /tmp/messy_demo
touch /tmp/messy_demo/notes.txt /tmp/messy_demo/script.py /tmp/messy_demo/README
mkdir -p /tmp/messy_demo/txt && touch /tmp/messy_demo/txt/notes.txt
./file_organizer.sh /tmp/messy_demo | tee outputs/file_organizer_output.txt
```
Notice how `notes.txt` is automatically saved as `txt/notes_1.txt` to prevent overwriting `txt/notes.txt`, and `README` is moved to `no_extension/README`.

---

## Execution Outputs Status (`outputs/`)

Because this repository was authored on a Windows 11 host where `bash` and `WSL` are not installed (see [`../Linux/command_outputs/toolchain_check.txt`](../Linux/command_outputs/toolchain_check.txt)):
- **Host static check:** [`outputs/static_audit_windows.txt`](./outputs/static_audit_windows.txt) verifies LF line endings, shebang lines, and file readability.
- **Pending live Linux run:** [`outputs/EXECUTION_PENDING.txt`](./outputs/EXECUTION_PENDING.txt) documents the exact commands to capture `system_info_output.txt`, `backup_output.txt`, and `file_organizer_output.txt` once you run them in Linux, WSL2, or Git Bash.
