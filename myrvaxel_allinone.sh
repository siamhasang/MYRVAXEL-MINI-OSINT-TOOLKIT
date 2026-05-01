#!/bin/bash

# ===== COLORS =====
green="\e[1;32m"
red="\e[1;31m"
yellow="\e[1;33m"
reset="\e[0m"

# ===== MAIN LOOP =====
while true; do

clear
echo -e "$red"
echo "███╗   ███╗██╗   ██╗██████╗ ██╗   ██╗ █████╗ ██╗  ██╗███████╗██╗"
echo -e "$yellow"
echo "████╗ ████║╚██╗ ██╔╝██╔══██╗██║   ██║██╔══██╗╚██╗██╔╝██╔════╝██║"
echo -e "$green"
echo "██╔████╔██║ ╚████╔╝ ██████╔╝██║   ██║███████║ ╚███╔╝ █████╗  ██║"
echo -e "$red"
echo "██║╚██╔╝██║  ╚██╔╝  ██╔══██╗╚██╗ ██╔╝██╔══██║ ██╔██╗ ██╔══╝  ██║"
echo -e "$yellow"
echo "██║ ╚═╝ ██║   ██║   ██║  ██║ ╚████╔╝ ██║  ██║██╔╝ ██╗███████╗███████╗"
echo -e "$green"
echo "╚═╝     ╚═╝   ╚═╝   ╚═╝  ╚═╝  ╚═══╝  ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚══════╝"

echo -e "$yellow"
echo "MYRVAXEL MINI"
echo -e "$green"
echo "TEAM BEST 11"
echo -e "$reset"

echo ""
echo -e "$yellow==============================================$reset"
echo -e "$green 1. Phone Number Info$reset"
echo -e "$green 2. Username Search$reset"
echo -e "$green 3. Email Lookup$reset"
echo -e "$green 4. IP Information$reset"
echo -e "$red   5. Exit$reset"
echo -e "$yellow==============================================$reset"

read -p "Select option: " choice

# ===== FUNCTIONS =====

phone_osint() {
python3 <<EOF
import phonenumbers
from phonenumbers import geocoder, carrier, timezone

number = input("Enter number with country code: ")

try:
    parsed = phonenumbers.parse(number)

    print("\\nValid:", phonenumbers.is_valid_number(parsed))
    print("Region:", geocoder.description_for_number(parsed, "en"))
    print("Carrier:", carrier.name_for_number(parsed, "en"))
    print("Timezone:", timezone.time_zones_for_number(parsed))

except:
    print("Invalid number format")
EOF
read -p "Press enter to continue..."
}

username_osint() {
read -p "Enter username: " user
echo ""
echo "Results:"
echo "Instagram: https://www.instagram.com/$user"
echo "TikTok: https://www.tiktok.com/@$user"
echo "GitHub: https://github.com/$user"
echo "Reddit: https://www.reddit.com/user/$user"
echo ""
read -p "Press enter to continue..."
}

email_osint() {
read -p "Enter email: " email
echo ""
echo "Search links:"
echo "Google: https://www.google.com/search?q=$email"
echo "Breach check: https://haveibeenpwned.com/"
echo ""
read -p "Press enter to continue..."
}

ip_osint() {
read -p "Enter IP address: " ip
echo ""
echo "IP Information:"
curl -s http://ip-api.com/json/$ip
echo ""
read -p "Press enter to continue..."
}

# ===== MENU =====

case $choice in
1) phone_osint ;;
2) username_osint ;;
3) email_osint ;;
4) ip_osint ;;
5) exit ;;
*) echo -e "$red Invalid option $reset"; sleep 1 ;;
esac

done