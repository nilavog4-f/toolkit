#!/usr/bin/env bash
# ══════════════════════════════════════════════════════════════════
#  Multi Tool  —  Kali Linux Edition
#  Usage: bash run.sh
#  Tools: OSINT  ·  Phone Intel  ·  Password Checker
# ══════════════════════════════════════════════════════════════════

# ── Colours ───────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
BCYAN='\033[1;36m'
MAGENTA='\033[0;35m'
BMAGENTA='\033[1;35m'
WHITE='\033[1;37m'
DIM='\033[2m'
YELLOW='\033[0;33m'
BYELLOW='\033[1;33m'
BOLD='\033[1m'
RESET='\033[0m'

# ── Helpers ───────────────────────────────────────────────────────
print_line() {
    printf '%0.s─' {1..66}
    echo
}

print_double() {
    printf '%0.s═' {1..66}
    echo
}

# ── Banner ────────────────────────────────────────────────────────
show_banner() {
    clear
    echo
    echo -e "${RED}${BOLD}    __  ___     ____  _   ______          __    ${RESET}"
    echo -e "${RED}${BOLD}   /  |/  /_ __/ / /_(_) /_  __/__  ___  / /   ${RESET}"
    echo -e "${RED}${BOLD}  / /|_/ / // / / __/ /   / / / _ \/ _ \/ /    ${RESET}"
    echo -e "${RED}${BOLD} /_/  /_/\_,_/_/\__/_/   /_/  \___/\___/_/     ${RESET}"
    echo
    echo -e "  ${DIM}${RED}▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄${RESET}"
    echo -e "  ${WHITE}  K A L I   L I N U X   E D I T I O N${RESET}  ${DIM}·  by @lfw.k4rma_${RESET}"
    echo -e "  ${DIM}${RED}▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀${RESET}"
    echo
}

# ── Menu ──────────────────────────────────────────────────────────
show_menu() {
    # outer frame
    echo -e "  ${DIM}${RED}╔══════════════════════════════════════════════════════════════╗${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${BOLD}${RED}◈  SELECT A TOOL  ◈${RESET}                                         ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}╠══════════════════════════════════════════════════════════════╣${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}                                                              ${DIM}${RED}║${RESET}"

    # Tool 1 — OSINT
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}┌────────────────────────────────────────────────────────┐${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}│${RESET}  ${BMAGENTA}[ 1 ]${RESET}  ${BOLD}${WHITE}OSINT FRAMEWORK${RESET}                    ${GREEN}● ACTIVE${RESET}  ${DIM}│${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}│${RESET}        ${DIM}⟫ Username  ⟫ Email  ⟫ IP  ⟫ Breach  ⟫ AI${RESET}        ${DIM}│${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}└────────────────────────────────────────────────────────┘${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}                                                              ${DIM}${RED}║${RESET}"

    # Tool 2 — Phone
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}┌────────────────────────────────────────────────────────┐${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}│${RESET}  ${BCYAN}[ 2 ]${RESET}  ${BOLD}${WHITE}PHONE INTEL${RESET}                         ${GREEN}● ACTIVE${RESET}  ${DIM}│${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}│${RESET}        ${DIM}⟫ Carrier  ⟫ Reverse  ⟫ Social  ⟫ AI${RESET}            ${DIM}│${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}└────────────────────────────────────────────────────────┘${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}                                                              ${DIM}${RED}║${RESET}"

    # Tool 3 — Password
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}┌────────────────────────────────────────────────────────┐${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}│${RESET}  ${BYELLOW}[ 3 ]${RESET}  ${BOLD}${WHITE}PASSWORD CHECKER${RESET}                   ${CYAN}◉ LOCAL${RESET}   ${DIM}│${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}│${RESET}        ${DIM}⟫ Personal-detail simulator  ⟫ 100% offline${RESET}     ${DIM}│${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}└────────────────────────────────────────────────────────┘${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}                                                              ${DIM}${RED}║${RESET}"

    # Tool 4 — Phishing
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}┌────────────────────────────────────────────────────────┐${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}│${RESET}  ${RED}[ 4 ]${RESET}  ${BOLD}${WHITE}PHISHING BUILDER${RESET}                  ${RED}⚠ REDTEAM${RESET}  ${DIM}│${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}│${RESET}        ${DIM}⟫ Templates  ⟫ Clone URL  ⟫ Capture Server${RESET}    ${DIM}│${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}└────────────────────────────────────────────────────────┘${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}                                                              ${DIM}${RED}║${RESET}"

    # Tool 5 — GeoTracker
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}┌────────────────────────────────────────────────────────┐${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}│${RESET}  ${GREEN}[ 5 ]${RESET}  ${BOLD}${WHITE}GEOTRACKER${RESET}                         ${GREEN}● ACTIVE${RESET}  ${DIM}│${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}│${RESET}        ${DIM}⟫ Cloudflare Link  ⟫ Location Capture  ⟫ Map${RESET}    ${DIM}│${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}└────────────────────────────────────────────────────────┘${RESET}  ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}                                                              ${DIM}${RED}║${RESET}"

    # Exit + bottom
    echo -e "  ${DIM}${RED}║${RESET}  ${DIM}[ 0 ]  EXIT${RESET}                                                ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}║${RESET}                                                              ${DIM}${RED}║${RESET}"
    echo -e "  ${DIM}${RED}╚══════════════════════════════════════════════════════════════╝${RESET}"
    echo
}

# ── Python check ──────────────────────────────────────────────────
check_python() {
    if ! command -v python3 &>/dev/null; then
        echo -e "  ${RED}[!] Python3 not found.${RESET}"
        echo -e "  ${DIM}    Run: sudo apt update && sudo apt install python3 python3-pip -y${RESET}"
        exit 1
    fi
}

# ── pip check ────────────────────────────────────────────────────
check_pip() {
    if ! command -v pip3 &>/dev/null; then
        echo -e "  ${CYAN}[*] Installing pip3...${RESET}"
        sudo apt install python3-pip -y -qq
    fi
}

# ── Install requirements ─────────────────────────────────────────
install_requirements() {
    echo -e "  ${CYAN}[*]${RESET} Checking requirements..."
    pip3 install -r requirements.txt -q --break-system-packages 2>/dev/null \
      || pip3 install -r requirements.txt -q 2>/dev/null \
      || {
            echo -e "  ${YELLOW}[!]${RESET} pip install failed — trying manually..."
            pip3 install requests rich pyfiglet ddgs -q --break-system-packages 2>/dev/null \
              || pip3 install requests rich pyfiglet ddgs -q 2>/dev/null
         }
    echo -e "  ${GREEN}[✔]${RESET} Requirements ready"
    echo
}

# ── Launch tools ─────────────────────────────────────────────────
launch_osint() {
    echo -e "  ${BMAGENTA}[◈]${RESET} ${BOLD}Launching OSINT Framework...${RESET}"
    echo
    sleep 0.4
    python3 osint2.py
}

launch_phone() {
    echo -e "  ${BCYAN}[◈]${RESET} ${BOLD}Launching Phone Intel...${RESET}"
    echo
    sleep 0.4
    python3 phone2.py
}

launch_password() {
    echo -e "  ${BYELLOW}[◈]${RESET} ${BOLD}Launching Password Checker...${RESET}"
    echo
    sleep 0.4
    python3 password_guesser.py
}

launch_phishing() {
    echo -e "  ${RED}[◈]${RESET} ${BOLD}Launching Phishing Builder...${RESET}"
    echo -e "  ${DIM}${RED}⚠  For authorized red team / penetration testing use only.${RESET}"
    echo
    sleep 0.6
    python3 phishing.py
}

launch_geo() {
    echo -e "  ${GREEN}[◈]${RESET} ${BOLD}Launching GeoTracker...${RESET}"
    echo
    sleep 0.4
    python3 geo.py
}

# ── Main loop ─────────────────────────────────────────────────────
main() {
    check_python
    check_pip

    while true; do
        show_banner
        install_requirements
        show_menu

        echo -ne "  ${RED}◈${RESET}  ${BOLD}${WHITE}Choose [1/2/3/0]:${RESET}  "
        read -r choice

        echo

        case "$choice" in
            1) launch_osint    ;;
            2) launch_phone    ;;
            3) launch_password ;;
            4) launch_phishing ;;
            5) launch_geo      ;;
            0)
                echo -e "  ${DIM}Exiting. Stay safe.${RESET}"
                echo
                exit 0
                ;;
            *)
                echo -e "  ${RED}[!]${RESET} Invalid choice — enter 1, 2, 3, or 0."
                sleep 1.2
                ;;
        esac

        echo
        echo -e "  ${DIM}${CYAN}══════════════════════════════════════════════════════${RESET}"
        echo -ne "  ${DIM}Press Enter to return to the menu...${RESET} "
        read -r
    done
}

main
