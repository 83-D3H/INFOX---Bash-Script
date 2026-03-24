#!/bin/bash

RED="\e[31m"
BLUE="\e[34m"
GREEN="\e[1;32m"
MAG="\e[1;95m"
RESET="\e[0m"



echo -e "\e[1;95m"
cat << "EOF"
██╗███╗   ██╗███████╗ ██████╗ ██╗  ██╗
██║████╗  ██║██╔════╝██╔═══██╗╚██╗██╔╝
██║██╔██╗ ██║█████╗  ██║   ██║ ╚███╔╝
██║██║╚██╗██║██╔══╝  ██║   ██║ ██╔██╗
██║██║ ╚████║██║     ╚██████╔╝██╔╝ ██╗
╚═╝╚═╝  ╚═══╝╚═╝      ╚═════╝ ╚═╝  ╚═╝

         INFOX - Simple Bash OSINT & Recon Tool
EOF
echo -e "\e[0m"

while true; do

printf "${BLUE}"
echo "Select an option:"
printf "${RESET}"
echo "1. Screen information"
echo "2. Show My Private and Public IP"
echo "3. Show Device MAC Address"
echo "4. Show IP Geo,ISP and More"
echo "5. Search Where Image Appears Online"
echo "6. Exit"
printf "${BLUE}"
read -p "Enter choice [1-6]: " choice
printf "${RESET}"

case $choice in
  1)
    echo
    printf "${GREEN}"
    echo "Resolution & Refresh Rate:"
    xrandr | grep '*'
    echo "Connected Displays:"
    xrandr | grep ' connected'
    sleep 2
    echo
    printf "${RESET}"
    ;;
  2)
    printf "${GREEN}"
    echo
    echo "Private IPv4 Address:"
    ip -4 addr show | awk '/inet / && $2 !~ /^127/ {print $2}'
    echo
    echo "Private IPv6 Address:"
    ip -6 addr show | awk '/inet6 / && $2 !~ /^::1/ {print $2}'
    echo
    echo "Public IPv4 Address:"
    curl -s ifconfig.me
    echo
    echo
    echo "Public IPv6 Address:"
    curl -s -6 ifconfig.me
    sleep 2
    echo
    printf "${RESET}"
    ;;
  3)
    printf "${GREEN}"
    echo
    echo "MAC Address:"
    ip link | awk '/link\/ether/ {print $2}'
    sleep 2
    echo
    printf "${RESET}"
    ;;
  4)
    read -p "Enter target IP (Empty =  My Public IP): " ip
    echo
    printf "${GREEN}"
    if [ -z "$ip" ]; then
      curl -s "http://ip-api.com/json/"
    else
      curl -s "http://ip-api.com/json/$ip"
    fi
    echo
    echo
    printf "${RESET}"
    sleep 2
    ;;
  5)
    read -p "Enter Local Image Path: " img
    [ -f "$img" ] || { printf "%b\n" "${RED}File not found${RESET}"; exit 1; }

    json=$(curl -s -F "files[]=@$img" https://uguu.se/upload)
    url=$(python3 -c 'import sys,json; print(json.load(sys.stdin)["files"][0]["url"])' <<< "$json")

    echo "Uploaded URL: $url"
    xdg-open "https://lens.google.com/uploadbyurl?url=$url"
    sleep 2
    echo
    ;;
  6)
    printf "${RED}"
    echo "Goodbye, stay cyber safe kid 👋"
    break
    ;;
  *)
    printf "${RED} Invalid Choice ${RESET}"
    sleep 2
    echo
    ;;
esac

done
