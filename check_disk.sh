#!/usr/bin/env bash
# Usage: ./check_disk.sh THRESHOLD SPACE_FILE INODE_FILE

usage() {
  # TODO: print the usage message to stderr and exit 2
  :
}

# TODO: require exactly 3 arguments
# TODO: require THRESHOLD to be digits only
# TODO: check both files exist, else print 'error: file not found: <path>' to stderr and exit 2

scan() {
  # $1 = threshold, $2 = label (SPACE or INODE), $3 = file
  # TODO: use awk to skip the header, skip rows where column 5 is not NN%,
  #       strip the % sign, and print '<label> <mount> <pct>%' when pct >= threshold
  :
}

# TODO: collect SPACE results first, then INODE results
# TODO: if nothing flagged print OK and exit 0; otherwise print results and exit 1
