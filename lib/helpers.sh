# Helpers available inside every recipe's run.sh / stop.sh / logs.sh.
# Recipes run with the tool's folder as the current directory.

say()  { printf '%s\n' "$*"; }
warn() { printf '\033[33m%s\033[0m\n' "$*" >&2; }
die()  { printf '\033[31m%s\033[0m\n' "$*" >&2; exit 1; }

# need cmd...  -> stop with a clear message if a program is missing
need() {
  for c in "$@"; do
    command -v "$c" >/dev/null 2>&1 || die "'$c' is not installed. Install it and try again."
  done
}

# secret NAME "command"  -> prints a value saved in state/<tool>.env,
# creating it with "command" the first time. Keeps keys stable across restarts.
secret() {
  local file="$DOING_STATE/$DOING_TOOL.env" val
  mkdir -p "$DOING_STATE"; touch "$file"; chmod 600 "$file"
  val=$(grep "^$1=" "$file" 2>/dev/null | head -1 | cut -d= -f2-)
  if [ -z "$val" ]; then
    val=$(eval "$2")
    echo "$1=$val" >> "$file"
  fi
  printf '%s' "$val"
}

open_url() {
  if command -v open >/dev/null 2>&1; then open "$1"
  elif command -v xdg-open >/dev/null 2>&1; then xdg-open "$1" >/dev/null 2>&1 &
  elif command -v start >/dev/null 2>&1; then start "$1"
  fi
}

# json_get file key  -> top-level value from a tool.json (strings, bools, arrays joined by ", ")
json_get() {
  if command -v jq >/dev/null 2>&1; then
    jq -r --arg k "$2" '.[$k] | if type=="array" then join(", ") elif .==null then "" else tostring end' "$1"
  elif command -v python3 >/dev/null 2>&1; then
    python3 -c 'import json,sys; v=json.load(open(sys.argv[1])).get(sys.argv[2],"")
print(", ".join(v) if isinstance(v,list) else ("true" if v is True else "false" if v is False else v))' "$1" "$2"
  else
    die "Install jq or python3 so DoingTools can read tool.json files."
  fi
}
