#!/usr/bin/env bash

set -u

CPU_THRESHOLD="${CPU_THRESHOLD:-80}"
MEMORY_THRESHOLD="${MEMORY_THRESHOLD:-80}"
DISK_THRESHOLD="${DISK_THRESHOLD:-85}"
PROCESS_THRESHOLD="${PROCESS_THRESHOLD:-300}"

LOG_FILE="${LOG_FILE:-system-health.log}"

timestamp() {
    date '+%Y-%m-%d %H:%M:%S'
}

log() {
    echo "[$(timestamp)] $*" | tee -a "$LOG_FILE"
}

# Read CPU counters from Linux /proc/stat
read_cpu() {
    awk '/^cpu / {
        idle = $5 + $6
        total = 0

        for (i = 2; i <= 9; i++) {
            total += $i
        }

        print total, idle
    }' /proc/stat
}

# Take two CPU readings one second apart
read -r total1 idle1 < <(read_cpu)

sleep 1

read -r total2 idle2 < <(read_cpu)

total_diff=$((total2 - total1))
idle_diff=$((idle2 - idle1))

if (( total_diff > 0 )); then
    CPU_USAGE=$(( (total_diff - idle_diff) * 100 / total_diff ))
else
    CPU_USAGE=0
fi

# Calculate memory usage
MEMORY_USAGE=$(awk '
    /MemTotal:/ {
        total=$2
    }

    /MemAvailable:/ {
        available=$2
    }

    END {
        if (total > 0) {
            printf "%.0f", ((total-available)/total)*100
        } else {
            print 0
        }
    }
' /proc/meminfo)

# Calculate root disk usage
DISK_USAGE=$(df -P / | awk 'NR==2 {
    gsub("%","",$5)
    print $5
}')

# Count processes
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

log "========== SYSTEM HEALTH =========="
log "CPU Usage: ${CPU_USAGE}%"
log "Memory Usage: ${MEMORY_USAGE}%"
log "Disk Usage: ${DISK_USAGE}%"
log "Process Count: ${PROCESS_COUNT}"

ALERT=0

if (( CPU_USAGE >= CPU_THRESHOLD )); then
    log "ALERT: CPU threshold exceeded"
    ALERT=1
fi

if (( MEMORY_USAGE >= MEMORY_THRESHOLD )); then
    log "ALERT: Memory threshold exceeded"
    ALERT=1
fi

if (( DISK_USAGE >= DISK_THRESHOLD )); then
    log "ALERT: Disk threshold exceeded"
    ALERT=1
fi

if (( PROCESS_COUNT >= PROCESS_THRESHOLD )); then
    log "ALERT: Process count threshold exceeded"
    ALERT=1
fi

if (( ALERT == 0 )); then
    log "STATUS: System health NORMAL"
else
    log "STATUS: System health WARNING"
fi

log "==================================="

exit "$ALERT"
