#!/usr/bin/env bash
set -euo pipefail

# Root dir = current working directory (where we copy startup.lua to and run it from)
ROOT_DIR="$(pwd)"
PARENT_DIR="$(cd .. && pwd)"

# Collect candidates
declare -a programs=()
declare -a program_paths=()

for d in "$PARENT_DIR"/*/; do
  [[ -d "$d" ]] || continue
  for subd in "$d"*/; do
    [[ -d "$subd" ]] || continue
    f="${subd}startup.lua"
    if [[ -f "$f" ]]; then
      # Check first line exactly equals -- ccprogram
      first_line="$(head -n 1 "$f" || true)"
      if [[ "$first_line" == "-- ccprogram" ]]; then
        name="$(basename "${subd%/}")"
        programs+=("$name")
        program_paths+=("$f")
      fi
    fi
  done
done

if ((${#programs[@]} == 0)); then
  echo "No cc programs found in: $PARENT_DIR/*/*/startup.lua with first line '-- ccprogram'"
  exit 0
fi

# --- Simple interactive selector (arrow keys + Enter) ---
selected=0

draw_menu() {
  printf "\033[2J\033[H"  # clear screen
  echo "Select a program (↑/↓, Enter to run, q to quit):"
  echo
  for i in "${!programs[@]}"; do
    if [[ $i -eq $selected ]]; then
      printf "  \033[7m> %s\033[0m\n" "${programs[$i]}"
    else
      printf "    %s\n" "${programs[$i]}"
    fi
  done
}

read_key() {
  # Reads one key press and returns:
  # up, down, enter, quit, other
  local k
  IFS= read -rsn1 k || return 1

  case "$k" in
    $'\x1b')
      # escape sequence
      IFS= read -rsn2 k || true
      case "$k" in
        "[A") echo "up" ;;
        "[B") echo "down" ;;
        *) echo "other" ;;
      esac
      ;;
    "") echo "enter" ;;   # Enter sends empty when -n1
    q|Q) echo "quit" ;;
    *) echo "other" ;;
  esac
}

while true; do
  draw_menu
  action="$(read_key)" || exit 1
  case "$action" in
    up)
      ((selected--))
      if ((selected < 0)); then selected=$((${#programs[@]} - 1)); fi
      ;;
    down)
      ((selected++))
      if ((selected >= ${#programs[@]})); then selected=0; fi
      ;;
    quit)
      printf "\033[2J\033[H"
      exit 0
      ;;
    enter)
      choice="${programs[$selected]}"
      src="${program_paths[$selected]}"
      dst="$ROOT_DIR/startup.lua"

      printf "\033[2J\033[H"
      echo "Running: $choice"
      echo "Source:  $src"
      echo "Target:  $dst"
      echo

      # Copy in, run, delete after exit (even if it errors)
      cleanup() {
        rm -f "$dst"
      }
      trap cleanup EXIT

      cp -f "$src" "$dst"

      if command -v lua >/dev/null 2>&1; then
        lua "$dst"
      else
        echo "Error: 'lua' not found in PATH."
        exit 1
      fi

      # cleanup will happen via trap
      exit 0
      ;;
  esac
done
