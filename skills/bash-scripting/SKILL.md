---
name: bash-scripting
description: >-
  Write, edit, or review Bash scripts that fail loudly and keep state
  contained: strict mode, small functions with local and readonly variables,
  modern Bash, set -e blind spots, and macOS userland traps. Use when creating
  or changing a .sh file or a script with a bash shebang.
metadata:
  license: MIT
  author: sickn33
  upstream: sickn33/agentic-awesome-skills — skills/bash-scripting (2138ff8)
---

## Purpose

Write Bash scripts that stop at the first real error and where no function
changes state it doesn't own. In an existing script, match its structure and
helpers. Build only what the task needs. For structured data or anything past
~150 lines, offer `ts-make-scripts` instead.

## Template

```bash
#!/usr/bin/env bash

set -Eeuo pipefail
shopt -s inherit_errexit
trap 'printf "error: %s failed on: %s\n" "${0##*/}" "$BASH_COMMAND" >&2' ERR

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
readonly SCRIPT_DIR

function die() { printf 'error: %s\n' "$*" >&2; exit 1; }
function has() { command -v "$1" >/dev/null 2>&1; }
function usage() { printf 'usage: %s <target>\n' "${0##*/}"; }

function main() {
  [[ $# -eq 1 ]] || { usage >&2; exit 2; }
  local -r target="$1"
  # ...
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  main "$@"
fi
```

The source guard lets tests `source` the script and call its functions.

## Functions and state

- All logic lives in functions. The top level holds only `set`, traps,
  constants and the call to `main`.
- Globals are constants: `UPPER_CASE`, set once at the top, then `readonly`
  (`readonly -a TOOLS=(jq git)` for lists). No function assigns a global.
- Every variable in a function is `local`. Use `local -r` for arguments and
  anything not reassigned.
- `local -r x="$(cmd)"` hides `cmd`'s failure, and so do `local`, `readonly`,
  `export` and `declare`. Write `local x; x="$(cmd)"; readonly x`, which keeps
  `x` local.
- A function takes its inputs as arguments and reads no globals except
  constants. Name required ones: `local -r path="${1:?path required}"`.
- Return data on stdout (`out="$(fn)"`) and success through the exit status.
  To fill an array, pass its name and use `local -n ref="$1"`.
- Keep functions small, one job each, named verb-first (`link_skill`,
  `read_config`).

## Modern Bash

Assume Bash 5 from Homebrew. Prefer:

- `[[ ]]` over `[ ]`, `$(( ))` over `expr`, `$(...)` over backticks.
- Arrays for lists and command lines, `declare -A` for lookups.
- `mapfile -t lines < <(cmd)` over read loops.
- `${v,,}` and `${v^^}` for case, `${v@Q}` to print a value quoted.
- `printf -v var` to assign without a subshell. `printf '%(%F %T)T' -1`
  gives the time without `date`.

Exception: a script that runs before Homebrew is installed, such as
`bootstrap.sh`, gets `/bin/bash` 3.2. There, avoid everything above except
`[[ ]]` and arrays. Also drop `inherit_errexit`, and expand an empty array as
`${a[@]+"${a[@]}"}`.

## `set -e` misses

- Inside a function called from `if f`, `f &&`, `f ||` or `! f`, errexit is
  off for the whole body.
- `((n++))` with `n=0` returns 1 and exits the script. Use `n=$((n + 1))`.
- `[[ c ]] && x` as a function's last line returns 1 when `c` is false.
- `cmd | while read` runs in a subshell, so its variables are lost. Use
  `done < <(cmd)`, and know that `cmd`'s exit status is lost too.
- `curl` exits 0 on HTTP errors. Always pass `-f`.

## macOS userland

| GNU | macOS |
| --- | --- |
| `sed -i 's/a/b/'` | `sed -i ''`. For both: temp file, then `mv`. |
| `date -d '1 day ago'` | `date -v-1d`, parse with `date -j -f` |
| `grep -P` | `grep -E` |
| `stat -c %s` | `stat -f %z` |
| `sha256sum` | `shasum -a 256` |
| `nproc` | `sysctl -n hw.ncpu` |
| `timeout`, `flock` | not installed |

## Rules

- Quote every expansion. Put `--` before input paths.
- Check required env vars up front: `: "${API_TOKEN:?set API_TOKEN}"`.
- A script that changes state must be safe to rerun: check before acting, so
  a second run does nothing.
- To replace a file, `mktemp` in the target's directory, write, then `mv`.
  Readers never see a half-written file.
- Data goes to stdout and messages to stderr. Use `printf`, not `echo`.
- `mktemp`, then `trap 'rm -rf -- "$tmp"' EXIT`, in that order. Never assign
  `TMPDIR`: macOS sets it and `mktemp` uses it.
- Iterate filenames with `find -print0` and `read -r -d ''`, never `$(ls)`.
- `rm -rf "$dir/"*` with an empty `$dir` starts at `/`. Use `"${dir:?}/"*`.
- Never `eval` input.

## Verify

1. `bash -n`, and `shellcheck -x` if installed. If it isn't, say so.
2. Run against a `mktemp -d` fixture, never against real targets. Include one
   failure case: non-zero exit with a message on stderr.

Report which steps ran and which were skipped.
