#!/usr/bin/env bash
# Usage: ./check_disk.sh THRESHOLD SPACE_FILE INODE_FILE

usage() {
  # TODO: print the usage message to stderr and exit 2
    echo "usage: check_disk.sh THRESHOLD SPACE_FILE INODE_FILE" >&2
    exit 2
}


# TODO: require exactly 3 arguments
if [[ $# -ne 3 ]]; then
    usage
fi
# TODO: require THRESHOLD to be digits only
if [[ ! "$1" =~ ^[0-9]+$ ]]; then
    usage
fi
# TODO: check both files exist, else print 'error: file not found: <path>' to stderr and exit 2
error=0

if [[ ! -f "$2" ]]; then
    echo "error: file not found: $2" >&2
    error=1
fi

if [[ ! -f "$3" ]]; then
    echo "error: file not found: $3" >&2
    error=1
fi

if [[ $error -eq 1 ]]; then
    exit 2
fi

scan() {
  # $1 = threshold, $2 = label (SPACE or INODE), $3 = file
  # TODO: use awk to skip the header, skip rows where column 5 is not NN%,
  #       strip the % sign, and print '<label> <mount> <pct>%' when pct >= threshold
  awk -v t="$1" -v label="$2" '
    $5 ~ /^[0-9]+%$/ {
        p = $5
        sub(/%/, "", p)
        if (p + 0 >= t + 0) {
            print label, $6, p "%"
        }
    }' "$3"
}

# TODO: collect SPACE results first, then INODE results
# TODO: if nothing flagged print OK and exit 0; otherwise print results and exit 1
out="$(scan "$1" SPACE "$2"; scan "$1" INODE "$3")"

if [ -z "$out" ]; then
    echo "OK"
    exit 0
else
    echo "$out"
    exit 1
fi