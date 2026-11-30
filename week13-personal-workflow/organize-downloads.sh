
#!/usr/bin/env bash

set -euo pipefail

SOURCE="${DOWNLOADS_DIR:-$HOME/Downloads}"
LOG="${ORGANIZER_LOG:-$HOME/.local/state/download-organizer.log}"
DRY_RUN=false

if [[ "${1:-}" == "--dry-run" ]]; then
    DRY_RUN=true
elif [[ $# -gt 0 ]]; then
    echo "Usage: $0 [--dry-run]"
    exit 1
fi

if [[ ! -d "$SOURCE" || -L "$SOURCE" ]]; then
    echo "Error: Invalid downloads directory: $SOURCE"
    exit 1
fi

mkdir -p "$(dirname "$LOG")"

log() {
    printf '[%s] %s\n' "$(date '+%F %T')" "$*" |
        tee -a "$LOG"
}

# Prevent multiple instances from running simultaneously.
exec 9>"${LOG}.lock"
flock -n 9 || exit 0

shopt -s nullglob

moved=0
skipped=0

log "Starting downloads organizer."

for file in "$SOURCE"/*; do
    [[ -f "$file" && ! -L "$file" ]] || continue

    filename="${file##*/}"
    lowercase="${filename,,}"

    case "$lowercase" in
        *.part|*.crdownload|*.tmp|*.download)
            log "Skipped incomplete download: $filename"
            skipped=$((skipped + 1))
            continue
            ;;
        *.pdf|*.doc|*.docx|*.txt|*.odt|*.pptx|*.xlsx)
            category="Documents"
            ;;
        *.png|*.jpg|*.jpeg|*.gif|*.webp|*.svg)
            category="Images"
            ;;
        *.zip|*.tar|*.gz|*.7z|*.rar)
            category="Archives"
            ;;
        *.deb|*.appimage|*.rpm)
            category="Installers"
            ;;
        *.mp4|*.mkv|*.mov|*.avi)
            category="Videos"
            ;;
        *)
            category="Other"
            ;;
    esac

    destination="$SOURCE/$category"
    target="$destination/$filename"

    # Do not follow symbolic links or overwrite folders.
    if [[ -L "$destination" ]] ||
       [[ -e "$destination" && ! -d "$destination" ]]; then
        log "Skipped unsafe destination: $destination"
        skipped=$((skipped + 1))
        continue
    fi

    # Never overwrite an existing file.
    if [[ -e "$target" || -L "$target" ]]; then
        log "Skipped duplicate: $filename"
        skipped=$((skipped + 1))
        continue
    fi

    if [[ "$DRY_RUN" == true ]]; then
        log "DRY RUN: $filename -> $category/"
        continue
    fi

    mkdir -p "$destination"
    mv -n -- "$file" "$destination/"

    if [[ ! -e "$file" ]]; then
        log "Moved: $filename -> $category/"
        moved=$((moved + 1))
    else
        log "Skipped: $filename"
        skipped=$((skipped + 1))
    fi
done

log "Finished. Moved: $moved | Skipped: $skipped"
