#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
REPO_ROOT="$(cd "$SKILL_DIR/.." && pwd)"

doc_key="${1:-root}"

validate_root() {
  local candidate="$1"
  [[ -n "$candidate" ]] || return 1
  [[ -d "$candidate" ]] || return 1
  [[ -f "$candidate/SKILL.md" ]] || return 1
  [[ -f "$candidate/references/INDEX.md" ]] || return 1
}

print_doc_path() {
  local root="$1"
  case "$doc_key" in
    root)
      printf '%s\n' "$root"
      ;;
    skill)
      printf '%s\n' "$root/SKILL.md"
      ;;
    index)
      printf '%s\n' "$root/references/INDEX.md"
      ;;
    state-management)
      printf '%s\n' "$root/references/JsEtsAPIReference/modules/ohos/@ohos.arkui.StateManagement (状态管理).md"
      ;;
    listeners)
      printf '%s\n' "$root/references/JsEtsAPIReference/topics/misc/状态变量变化监听.md"
      ;;
    app-storage-v1)
      printf '%s\n' "$root/references/JsEtsAPIReference/topics/misc/应用级变量的状态管理.md"
      ;;
    v1-decorators)
      printf '%s\n' "$root/references/JsEtsAPIReference/topics/misc/状态管理V1装饰器参数.md"
      ;;
    *)
      printf 'unknown doc key: %s\n' "$doc_key" >&2
      exit 2
      ;;
  esac
}

candidates=(
  "${HARMONY_NEXT_SKILL_ROOT:-}"
  "${CODEX_HOME:-}/skills/harmony-next"
  "$HOME/.agents/skills/harmony-next"
  "$HOME/.codex/skills/harmony-next"
  "$HOME/.claude/skills/harmony-next"
  "$HOME/.nolon/skills/harmony-next"
  "$REPO_ROOT/harmony-next.skills-master/harmony-next"
)

for candidate in "${candidates[@]}"; do
  if validate_root "$candidate"; then
    print_doc_path "$candidate"
    exit 0
  fi
done

printf '%s\n' \
  "harmony-next skill not found." \
  "Set HARMONY_NEXT_SKILL_ROOT or install harmony-next into a common skills directory." >&2
exit 1
