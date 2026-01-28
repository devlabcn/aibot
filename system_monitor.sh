#!/bin/bash

# Function to display CPU usage
show_cpu_usage() {
    echo "=== CPU Usage ==="
    cpu_info=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
    echo "CPU Usage: ${cpu_info}%"
    echo ""
}

# Function to display memory usage
show_memory_usage() {
    echo "=== Memory Usage ==="
    free -h | grep -v Swap
    echo ""
}

# Function to display disk usage
show_disk_usage() {
    echo "=== Disk Usage ==="
    df -h | grep -E '^/dev/' | awk '{print $1" "$5" "$6}'
    echo ""
}

# Function to display network statistics
show_network_stats() {
    echo "=== Network Statistics ==="
    # Get network interface stats (excluding loopback)
    netstat -i | grep -E 'eth|wlan|enp|wlp' || echo "No active network interfaces found"
    echo ""
}

# Function to display network I/O
show_network_io() {
    echo "=== Network I/O (KB/s) ==="
    # Get initial values
    initial_rx=$(cat /proc/net/dev | grep -E 'eth|wlan|enp|wlp' | awk '{rx += $2} END {print rx+0}')
    initial_tx=$(cat /proc/net/dev | grep -E 'eth|wlan|enp|wlp' | awk '{tx += $10} END {print tx+0}')
    
    sleep 1
    
    # Get values after 1 second
    final_rx=$(cat /proc/net/dev | grep -E 'eth|wlan|enp|wlp' | awk '{rx += $2} END {print rx+0}')
    final_tx=$(cat /proc/net/dev | grep -E 'eth|wlan|enp|wlp' | awk '{tx += $10} END {print tx+0}')
    
    # Calculate difference
    rx_diff=$(( ($final_rx - $initial_rx) / 1024 ))
    tx_diff=$(( ($final_tx - $initial_tx) / 1024 ))
    
    echo "Received: ${rx_diff} KB/s"
    echo "Transmitted: ${tx_diff} KB/s"
    echo ""
}

# Main function to run all checks
main() {
    echo "System Monitoring Report - $(date)"
    echo "========================================="
    show_cpu_usage
    show_memory_usage
    show_disk_usage
    show_network_stats
    show_network_io
}

# Run main function
main