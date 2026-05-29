#!/usr/bin/env bash

function ctrl_c(){
  echo -e "\n\t[!] Exiting...\n"
  tput cnorm; exit 1
}

trap ctrl_c SIGINT

function main(){
  old_process=$(ps -eo user,command)

  while true; do
    new_process=$(ps -eo user,command)
    diff <(echo "$old_process") <(echo "$new_process") | grep "[\>\<]" | grep -vE "command|kworker"
    old_process=$new_process
  done
}

main
