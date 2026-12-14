# Shared by the pre-commit and commit-msg hooks.
# The private patterns live in .git/info/private-patterns: never committed, so this
# public script does not reveal what it protects. One extended regex per line,
# matched case-insensitively; lines starting with # are comments.

load_patterns() {
  local list
  list="$(git rev-parse --git-path info/private-patterns)"
  if [ ! -s "$list" ]; then
    echo "privacy guard: $list is missing or empty, so nothing can be checked. Refusing to commit." >&2
    exit 1
  fi
  PATTERNS="$(mktemp)"
  trap 'rm -f "$PATTERNS"' EXIT
  grep -v -e '^[[:space:]]*#' -e '^[[:space:]]*$' "$list" > "$PATTERNS" || true
  if [ ! -s "$PATTERNS" ]; then
    echo "privacy guard: $list has no patterns. Refusing to commit." >&2
    exit 1
  fi
}
