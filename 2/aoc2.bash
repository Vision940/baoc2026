#!/usr/bin/env bash

(( BASH_VERSINFO[0] > 4 || (BASH_VERSINFO[0] == 4 && BASH_VERSINFO[1] >=3) )) || {
  echo -e "[\033[31;1mERROR\033[0m]: Need bash 4.3 or above"
  exit 1
}

order=roygbv

get_dist() {
  local char="$1" next="$2"
  [[ "$order" =~ "$char" ]] || return 1
  [[ "$order" =~ "$next" ]] || return 1
  local dist="$order$order"
  dist="${dist#*$char}"
  dist="${dist%%$next*}$next"
  REPLY="${#dist}"
}

total_dist() {
  local tot prev=r
  while read -n 1 -r input; do
    get_dist $prev $input
    ((tot+=REPLY))
    prev="$input"
  done
  echo "distance: $tot"
}

echo -n "sol1: "
total_dist < input

declare -A counts
while read -n 1 -r input; do
  [[ -n "$input" ]] || continue
  [[ -v "counts[$input]" ]] || counts[$input]=0
  ((counts[$input]+=1))
done < input

get_x_chars() {
  local num=$1 char=$2 spaces
  printf -v spaces '%*s' "$num" ""
  printf -v REPLY '%s' "${spaces// /$char}"
}

longorder=rvbgyo
while read -n 1 char; do
  [[ -n "$char" ]] || continue
  [[ -v "counts[$char]" ]] || continue
  get_x_chars ${counts[$char]} $char
  rearranged="$rearranged$REPLY"
done <<<"$longorder"

echo -n "sol2: "
total_dist <<<"$rearranged"

