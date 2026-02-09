#!/data/data/com.termux/files/usr/bin/bash

# ===== Colors =====
RED="\033[1;31m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
BLUE="\033[1;34m"
CYAN="\033[1;36m"
RESET="\033[0m"

REPORT="security_report.txt"

banner() {
clear
echo -e "${CYAN}"
echo "======================================"
echo "   🔐 HaiderNetSec - Smart Net Security"
echo "======================================"
echo -e "${RESET}"
}

pause() {
read -p "Press Enter to continue..."
}

network_info() {
echo -e "${BLUE}[*] Network Information${RESET}"
ip a | grep inet | tee -a $REPORT
}

device_discovery() {
echo -e "${YELLOW}[*] Device Discovery (Authorized Only)${RESET}"
read -p "Enter network range (e.g. 192.168.1.0/24): " net
nmap -sn $net | tee -a $REPORT
}

port_scan() {
echo -e "${YELLOW}[*] Port Scan${RESET}"
read -p "Enter target IP: " target
nmap $target | tee -a $REPORT
}

speed_test() {
echo -e "${GREEN}[*] Internet Speed Test${RESET}"
speedtest-cli | tee -a $REPORT
}

dns_check() {
echo -e "${CYAN}[*] DNS Configuration${RESET}"
cat /etc/resolv.conf | tee -a $REPORT
}

smart_analysis() {
echo -e "${BLUE}[AI] Smart Security Analysis${RESET}"

if [ ! -f "$REPORT" ]; then
  echo -e "${RED}No report found. Run scans first.${RESET}"
  return
fi

open_ports=$(grep -i "open" $REPORT | wc -l)
devices=$(grep -i "Nmap scan report" $REPORT | wc -l)

echo
echo -e "${CYAN}Summary:${RESET}"
echo "Open Ports  : $open_ports"
echo "Devices Seen: $devices"
echo

if [ "$open_ports" -eq 0 ] && [ "$devices" -le 5 ]; then
  echo -e "${GREEN}Risk Level: LOW ✅${RESET}"
  echo "- Network looks clean"
  echo "- No exposed services detected"
elif [ "$open_ports" -le 5 ]; then
  echo -e "${YELLOW}Risk Level: MEDIUM ⚠️${RESET}"
  echo "- Some services are exposed"
  echo "- Review open ports"
else
  echo -e "${RED}Risk Level: HIGH 🚨${RESET}"
  echo "- Too many open ports"
  echo "- Possible attack surface"
  echo "- Secure your router immediately"
fi
}

while true
do
banner
echo -e "${GREEN}1) Network Information${RESET}"
echo -e "${GREEN}2) Device Discovery${RESET}"
echo -e "${GREEN}3) Port Scan${RESET}"
echo -e "${GREEN}4) Speed Test${RESET}"
echo -e "${GREEN}5) DNS Check${RESET}"
echo -e "${GREEN}6) Smart AI Analysis 🤖${RESET}"
echo -e "${RED}0) Exit${RESET}"
echo
read -p "Choose option: " choice

case $choice in
1) network_info; pause ;;
2) device_discovery; pause ;;
3) port_scan; pause ;;
4) speed_test; pause ;;
5) dns_check; pause ;;
6) smart_analysis; pause ;;
0) exit ;;
*) echo -e "${RED}Invalid option${RESET}"; pause ;;
esac
done
