#!/usr/bin/env bash
# ============================================================================
# Script: system_info.sh
# Purpose: Display essential system, user, host, date/time, disk, and memory
#          information in a clean, beginner-friendly format.
# Usage:   ./system_info.sh
# ============================================================================

set -u

print_header() {
    echo "============================================================"
    echo " $1"
    echo "============================================================"
}

print_header "SYSTEM INFORMATION REPORT"

# 1. Operating system & kernel details
echo "[Operating System & Kernel]"
if [[ -f /etc/os-release ]]; then
    # Source only PRETTY_NAME safely via grep/cut without executing arbitrary lines
    os_name=$(grep -E '^PRETTY_NAME=' /etc/os-release | head -n 1 | cut -d '=' -f 2- | tr -d '"')
    echo "  OS Distribution : ${os_name:-Unknown Linux}"
else
    echo "  OS Platform     : $(uname -s 2>/dev/null || echo 'Unknown')"
fi
echo "  Kernel Version  : $(uname -r 2>/dev/null || echo 'Unavailable')"
echo "  Architecture    : $(uname -m 2>/dev/null || echo 'Unavailable')"
echo ""

# 2. Current user & hostname
echo "[User & Host Identity]"
current_user=$(whoami 2>/dev/null || echo "${USER:-Unknown}")
host_name=$(hostname 2>/dev/null || uname -n 2>/dev/null || echo "Unknown")
echo "  Current User    : $current_user"
echo "  Hostname        : $host_name"
echo "  Working Dir     : $(pwd)"
echo ""

# 3. Current date and time
echo "[Date & Time]"
echo "  Local Timestamp : $(date '+%Y-%m-%d %H:%M:%S %Z' 2>/dev/null || date)"
echo ""

# 4. Disk usage
echo "[Disk Usage]"
if command -v df >/dev/null 2>&1; then
    df -h | sed 's/^/  /'
else
    echo "  df command not available on this system."
fi
echo ""

# 5. Memory information (supports Linux 'free', /proc/meminfo, and macOS fallback)
echo "[Memory Information]"
if command -v free >/dev/null 2>&1; then
    free -h | sed 's/^/  /'
elif [[ -r /proc/meminfo ]]; then
    grep -E '^(MemTotal|MemFree|MemAvailable|SwapTotal|SwapFree):' /proc/meminfo | sed 's/^/  /'
elif command -v vm_stat >/dev/null 2>&1; then
    vm_stat | head -n 8 | sed 's/^/  /'
else
    echo "  Memory reporting tool (free / /proc/meminfo) is not supported on this environment."
fi

echo ""
print_header "END OF REPORT"
