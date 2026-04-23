#!/bin/bash

# --- Help Feature ---
# This block runs before the loop if an argument is passed
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    echo "Usage: ./sysinfo.sh"
    echo ""
    echo "This script provides a real-time dashboard for your Linux system."
    echo "Options include system specs, disk usage, logged-in users, and top processes."
    exit 0
fi

while true; do
    # --- Header with Timestamp ---
    NOW=$(date +"%Y-%m-%d %H:%M:%S")
    echo "=========================================================="
    echo "                SYSTEM INFORMATION UTILITY                "
    echo "             Generated on: $NOW"
    echo "=========================================================="

    # --- Menu Display ---
    echo "Welcome, select one of the following options:"
    echo "1: Show System Info"
    echo "2: Show Disk Usage"
    echo "3: Show Current Users"
    echo "4: Show Top Processes"
    echo "5: Exit"
    echo "----------------------------------------------------------"

    read -p "Enter selection [1-5]: " choice
    echo ""

    if [ "$choice" == "1" ]; then
        echo ">>> SYSTEM INFO <<<"
        echo "OS: $(grep '^PRETTY_NAME' /etc/os-release | cut -d'=' -f2 | tr -d '"')"
        echo "Hostname: $(hostname)"
        echo "Kernel: $(uname -r)"
        echo "Uptime: $(uptime -p)"

    elif [ "$choice" == "2" ]; then
        echo ">>> DISK USAGE <<<"
        df -h --total | grep -E 'Filesystem|total'

    elif [ "$choice" == "3" ]; then
        echo ">>> CURRENT USERS <<<"
        w

    elif [ "$choice" == "4" ]; then
        echo ">>> TOP 5 CPU-INTENSIVE PROCESSES <<<"
        # Table Header
        echo "+------+-------+--------+----------------------+"
        printf "| %-4s | %-5s | %-6s | %-20s |\n" "PID" "User" "CPU%" "Command"
        echo "+------+-------+--------+----------------------+"
        
        # Fetching top 5 processes by CPU usage
        # ps flags: -e (all), -o (format), --sort (descending cpu)
        ps -eo pid,user,pcpu,comm --sort=-pcpu | head -n 6 | tail -n 5 | while read pid user cpu comm; do
            printf "| %-4s | %-5s | %-6s | %-20s |\n" "$pid" "$user" "$cpu%" "$comm"
        done
        echo "+------+-------+--------+----------------------+"

    elif [ "$choice" == "5" ]; then
        echo "Exiting. Goodbye!"
        exit 0
    else
        echo "Invalid selection."
    fi

    echo ""
    read -p "Press [Enter] to return to menu..."
    clear
done
