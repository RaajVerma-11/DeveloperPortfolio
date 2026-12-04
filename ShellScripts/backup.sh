#!/usr/bin/env bash
# ============================================================================
# Script: backup.sh
# Purpose: Safely back up a user-specified source directory into a timestamped
#          folder inside a target backup directory.
# Usage:   ./backup.sh <source_directory> [backup_parent_directory]
# Example: ./backup.sh ./sample_data ./backups
# ============================================================================

set -u

usage() {
    echo "Usage: $0 <source_directory> [backup_parent_directory]"
    echo "  <source_directory>         Directory to back up (required)"
    echo "  [backup_parent_directory]  Where backups are stored (default: ./backups)"
}

# Handle --help / -h
if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    usage
    exit 0
fi

# Accept source directory from argument or prompt user interactively
source_dir="${1:-}"
if [[ -z "$source_dir" ]]; then
    read -r -p "Enter the source directory path to back up: " source_dir
fi

# Validate non-empty input
if [[ -z "$source_dir" ]]; then
    echo "[ERROR] No source directory provided." >&2
    usage >&2
    exit 1
fi

# Validate that source exists and is a directory
if [[ ! -e "$source_dir" ]]; then
    echo "[ERROR] Source path does not exist: '$source_dir'" >&2
    exit 1
fi

if [[ ! -d "$source_dir" ]]; then
    echo "[ERROR] Source path is not a directory: '$source_dir'" >&2
    exit 1
fi

if [[ ! -r "$source_dir" ]]; then
    echo "[ERROR] Source directory is not readable: '$source_dir'" >&2
    exit 1
fi

# Resolve destination backup parent directory (default: ./backups)
backup_parent="${2:-./backups}"

# Prevent recursive copy if backup_parent is inside source_dir
abs_source=$(cd "$source_dir" 2>/dev/null && pwd) || {
    echo "[ERROR] Failed to resolve source directory path: '$source_dir'" >&2
    exit 1
}

# Create backup parent directory if needed
if ! mkdir -p "$backup_parent"; then
    echo "[ERROR] Failed to create backup directory: '$backup_parent'" >&2
    exit 1
fi

abs_backup_parent=$(cd "$backup_parent" 2>/dev/null && pwd) || {
    echo "[ERROR] Failed to resolve backup directory path: '$backup_parent'" >&2
    exit 1
}

case "$abs_backup_parent/" in
    "$abs_source/"*)
        echo "[ERROR] Backup directory cannot be inside the source directory." >&2
        exit 1
        ;;
esac

# Build timestamped backup destination path
folder_name=$(basename "$abs_source")
timestamp=$(date '+%Y%m%d_%H%M%S')
dest_dir="${abs_backup_parent}/${folder_name}_backup_${timestamp}"

# Ensure destination does not already exist
if [[ -e "$dest_dir" ]]; then
    echo "[ERROR] Destination already exists: '$dest_dir'. Wait 1 second and retry." >&2
    exit 1
fi

echo "[INFO] Starting backup..."
echo "[INFO] Source      : $abs_source"
echo "[INFO] Destination : $dest_dir"

# Copy directory contents safely preserving attributes where supported
if cp -a "$abs_source" "$dest_dir" 2>/dev/null || cp -R "$abs_source" "$dest_dir"; then
    file_count=$(find "$dest_dir" -type f 2>/dev/null | wc -l | tr -d ' ')
    echo "[SUCCESS] Backup completed successfully."
    echo "[INFO] Files backed up: ${file_count:-unknown}"
    echo "[INFO] Saved to       : $dest_dir"
    exit 0
else
    echo "[FAILURE] Backup failed while copying files from '$abs_source' to '$dest_dir'." >&2
    exit 1
fi
