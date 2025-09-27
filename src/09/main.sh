#!/bin/bash
sudo rm -rf /var/www/metrics/index.html
OUTPUT_FILE="/var/www/metrics/index.html"
touch "$OUTPUT_FILE"
sudo chown $USER:$USER "$OUTPUT_FILE"

update_metrics() {
    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1}')

    RAM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
    RAM_USED=$(free -m | awk '/Mem:/ {print $3}')
    RAM_PERCENT=$(echo "scale=2; $RAM_USED * 100 / $RAM_TOTAL" | bc)
    
    DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
    DISK_TOTAL=$(df -h / | awk 'NR==2 {print $2}' | sed 's/[^0-9.]//g')
    DISK_USED=$(df -h / | awk 'NR==2 {print $3}' | sed 's/[^0-9.]//g')

cat <<EOF > "$OUTPUT_FILE"
# HELP cpu_usage_percent CPU usage in percent
# TYPE cpu_usage_percent gauge
cpu_usage_percent $CPU_USAGE

# HELP ram_used_mb RAM used in MB
# TYPE ram_used_mb gauge
ram_used_mb $RAM_USED

# HELP ram_usage_percent RAM usage in percent
# TYPE ram_usage_percent gauge
ram_usage_percent $RAM_PERCENT

# HELP disk_used_gb Disk space used in GB
# TYPE disk_used_gb gauge
disk_used_gb $DISK_USED

# HELP disk_usage_percent Disk usage in percent
# TYPE disk_usage_percent gauge
disk_usage_percent $DISK_USAGE
EOF
}

while true; do
    update_metrics
    sleep 5
done