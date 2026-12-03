#!/usr/bin/env bash

(( BASH_VERSINFO[0] >= 5 && (BASH_VERSINFO[0] == 5 && BASH_VERSINFO[1] >=2) )) || {
  echo -e "[\033[31;1mERROR\033[0m]: Need bash 5.2 or above"
  exit 1
}

ids=()
while read -r id; do
  [[ ! -v 'ids[id]' ]] && ids[id]=0
  ((ids[id]++))
done < input

count=${#ids[@]} id_count=(${ids[@]@k}) count_to_id=()
for ((i=0;i<count*2;i+=2)); do
  count_to_id[id_count[i+1]]+="${id_count[i]},"
done <<<"${id_count[@]}"

counts=(${!count_to_id[@]}) nums=0 mult=1
for ((i=${#counts[@]}-1;i>=0;i--)); do
  IFS=',' read -ra highest <<<"${count_to_id[counts[i]]}"
  for num in ${highest[@]}; do
    ((mult*=num))
    ((nums++))
    ((nums >= 3 )) && break
  done
  ((nums >= 3 )) && break
done
echo sol1: $mult

nums=0 mult=1
for ((i=0;i<${#counts[@]};i++)); do
  IFS=',' read -ra lowest <<<"${count_to_id[counts[i]]}"
  for num in ${lowest[@]}; do
    ((mult*=num))
    ((nums++))
    ((nums >= 3 )) && break
  done
  ((nums >= 3 )) && break
done
echo sol2: $mult

