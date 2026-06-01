#!/bin/bash

#colours
Red="\033[0;31m"
Green="\033[0;32m"
Blue="\033[0;34m"
Yellow="\033[1;33m"
NC="\033[0m"

#check root
if [[ EUID -ne 0 ]]
then
   echo -e  "${Yellow}YOU HAVE NOT PRIVILIEG TO USE THIS SCRIPT!${NC}"
   exit 1
fi


mapfile -t log_file < services.txt
filepath="/var/log" 
log_save="/home/vboxuser/Desktop/error.log" 

pattern="error|warning|failed|denied"

mkdir -p "$log_save"
len_arr=${#log_file[@]}

for((i=0;i<len_arr;i++))
do
file="$filepath/${log_file[$i]}"

if [[ -f "$file" ]]  
then

log=$(tail -5 "$file") 

count=$(echo "$log" | grep -Eic "$pattern") 

     if echo "$log" | egrep -Eqi "$pattern" 
then

     echo "${Green}-------------------$(date) ${log_file[$i]} log------------------------" >> "$log_save/${log_file[$i]}${NC}" 

     echo -e "${Red}we found  some suspicious activies ${log_file[$i]} --> Error:$count ${NC}" 

     echo "${Red}$log" >> "$log_save/${log_file[$i]}${NC}" 
else
      echo -e "${Green}Not any suspicious activies in ${log_file[$i]}${NC}"
fi
else
      echo -e "${Yellow}This ${log_file[$i]} is not found please check!${NC}"
fi
done
