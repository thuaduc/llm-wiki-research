#!/usr/bin/env bash
# wiki.sh — CLI helper for the research LLM wiki
# Usage: ./wiki.sh <command> [args]

set -euo pipefail

WIKI_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WIKI_DIR="$WIKI_ROOT/wiki"
RAW_DIR="$WIKI_ROOT/raw"
LOG_FILE="$WIKI_DIR/log.md"

usage() {
  cat <<EOF
Usage: ./wiki.sh <command> [args]

Commands:
  search <term>     Search wiki pages for a term (uses ripgrep if available, else grep)
  recent [N]        Show last N log entries (default: 5)
  new               List raw/ files not yet logged (candidates for ingest)
  stats             Count pages by wiki subdirectory

EOF
  exit 1
}

cmd_search() {
  local term="${1:-}"
  if [[ -z "$term" ]]; then
    echo "Usage: ./wiki.sh search <term>" >&2
    exit 1
  fi
  echo "=== Searching wiki for: $term ==="
  echo ""
  if command -v rg &>/dev/null; then
    rg --color=always --heading --line-number --smart-case "$term" "$WIKI_DIR" || true
  else
    grep --color=always --include="*.md" -rn "$term" "$WIKI_DIR" || true
  fi
}

cmd_recent() {
  local n="${1:-5}"
  echo "=== Last $n log entries ==="
  echo ""
  if [[ ! -f "$LOG_FILE" ]]; then
    echo "log.md not found at $LOG_FILE" >&2
    exit 1
  fi
  grep "^## \[" "$LOG_FILE" | tail -n "$n"
}

cmd_new() {
  echo "=== Raw files not yet logged ==="
  echo ""
  if [[ ! -d "$RAW_DIR" ]]; then
    echo "raw/ directory not found at $RAW_DIR" >&2
    exit 1
  fi

  local logged_titles=""
  if [[ -f "$LOG_FILE" ]]; then
    # Extract title portion after "ingest | " from log entries
    logged_titles=$(grep "^## \[" "$LOG_FILE" | grep " ingest | " | sed 's/.*ingest | //' | tr '[:upper:]' '[:lower:]' || true)
  fi

  local found=0
  while IFS= read -r -d '' file; do
    local basename
    basename=$(basename "$file")
    # Skip hidden files and the assets directory
    [[ "$basename" == .* ]] && continue
    [[ "$basename" == "assets" ]] && continue

    local name_lower
    name_lower=$(echo "$basename" | tr '[:upper:]' '[:lower:]' | sed 's/\.[^.]*$//')

    # Check if this filename (roughly) appears in log ingest entries
    if ! echo "$logged_titles" | grep -qF "$name_lower" 2>/dev/null; then
      echo "  $file"
      found=1
    fi
  done < <(find "$RAW_DIR" -maxdepth 2 -type f -print0 2>/dev/null)

  if [[ $found -eq 0 ]]; then
    echo "  (none — all raw files appear to be logged, or raw/ is empty)"
  fi
}

cmd_stats() {
  echo "=== Wiki page counts ==="
  echo ""
  for subdir in papers concepts entities syntheses; do
    local dir="$WIKI_DIR/$subdir"
    if [[ -d "$dir" ]]; then
      local count
      count=$(find "$dir" -name "*.md" | wc -l | tr -d ' ')
      printf "  %-12s %s pages\n" "$subdir" "$count"
    else
      printf "  %-12s (directory not found)\n" "$subdir"
    fi
  done
  echo ""
  local total
  total=$(find "$WIKI_DIR" -name "*.md" | wc -l | tr -d ' ')
  printf "  %-12s %s files\n" "TOTAL" "$total"
  echo ""
  if [[ -d "$RAW_DIR" ]]; then
    local raw_count
    raw_count=$(find "$RAW_DIR" -type f -not -path "*/assets/*" -not -name ".*" | wc -l | tr -d ' ')
    printf "  %-12s %s files\n" "raw/" "$raw_count"
  fi
}

# --- Dispatch ---

if [[ $# -eq 0 ]]; then
  usage
fi

command="$1"
shift

case "$command" in
  search)  cmd_search "$@" ;;
  recent)  cmd_recent "$@" ;;
  new)     cmd_new "$@" ;;
  stats)   cmd_stats "$@" ;;
  *)
    echo "Unknown command: $command" >&2
    echo ""
    usage
    ;;
esac
