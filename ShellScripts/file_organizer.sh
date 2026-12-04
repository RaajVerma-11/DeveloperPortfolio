#!/usr/bin/env bash
# ============================================================================
# Script: file_organizer.sh
# Purpose: Organize files in a directory into subfolders by file extension,
#          safely handling files without extensions and avoiding overwrites.
# Usage:   ./file_organizer.sh [target_directory]
# Example: ./file_organizer.sh ./test_messy_folder
# ============================================================================

set -u

usage() {
    echo "Usage: $0 [target_directory]"
    echo "  [target_directory]  Folder to organize (default: current directory '.')"
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    usage
    exit 0
fi

target_dir="${1:-.}"

# Validate target directory
if [[ ! -e "$target_dir" ]]; then
    echo "[ERROR] Target path does not exist: '$target_dir'" >&2
    exit 1
fi

if [[ ! -d "$target_dir" ]]; then
    echo "[ERROR] Target path is not a directory: '$target_dir'" >&2
    exit 1
fi

abs_target=$(cd "$target_dir" 2>/dev/null && pwd) || {
    echo "[ERROR] Could not access directory: '$target_dir'" >&2
    exit 1
}

script_name=$(basename "$0")
moved_count=0
skipped_count=0

echo "[INFO] Organizing files in: $abs_target"

# Iterate safely over immediate entries in target directory
shopt -s nullglob
for item in "$abs_target"/*; do
    # Only organize regular files (skip subdirectories and symlinks)
    if [[ ! -f "$item" || -L "$item" ]]; then
        continue
    fi

    filename=$(basename "$item")

    # Never move the organizer script itself if located inside target_dir
    if [[ "$filename" == "$script_name" ]]; then
        echo "[SKIP] Preserving script file: $filename"
        skipped_count=$((skipped_count + 1))
        continue
    fi

    # Determine folder name by extension
    if [[ "$filename" == *.* && "$filename" != .* ]]; then
        raw_ext="${filename##*.}"
        ext_lower=$(printf '%s' "$raw_ext" | tr '[:upper:]' '[:lower:]')
        dest_folder="$abs_target/$ext_lower"
        base_name="${filename%.*}"
        ext_suffix=".$raw_ext"
    else
        dest_folder="$abs_target/no_extension"
        base_name="$filename"
        ext_suffix=""
    fi

    # Create destination folder automatically
    if ! mkdir -p "$dest_folder"; then
        echo "[ERROR] Could not create folder '$dest_folder' for '$filename'" >&2
        skipped_count=$((skipped_count + 1))
        continue
    fi

    # Prevent overwriting existing files by appending _1, _2, ...
    dest_path="$dest_folder/$filename"
    counter=1
    while [[ -e "$dest_path" ]]; do
        dest_path="$dest_folder/${base_name}_${counter}${ext_suffix}"
        counter=$((counter + 1))
    done

    if mv -- "$item" "$dest_path"; then
        dest_rel="${dest_path#"$abs_target"/}"
        echo "[MOVED] $filename -> $dest_rel"
        moved_count=$((moved_count + 1))
    else
        echo "[ERROR] Failed to move '$filename'" >&2
        skipped_count=$((skipped_count + 1))
    fi
done
shopt -u nullglob

echo ""
echo "[SUMMARY] Organization complete."
echo "  Files moved   : $moved_count"
echo "  Files skipped : $skipped_count"
