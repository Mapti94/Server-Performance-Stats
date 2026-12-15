echo -e "System Info: \nHost: $(hostname) | OS: $(grep PRETTY_NAME /etc/os-release | cut -d'"' -f2) | Kernel: $(uname -r)\n"

echo -e "Failed Services, if any: \n$(systemctl --failed --no-legend --plain | awk '{print $1}' | paste -sd ' ' - | sed 's/^$/None/')\n"

echo -e "Your CPU usage: \n$(LC_ALL=C top -bn2 -d 0.5 | grep "^%Cpu" | tail -1 | awk -v c=$(nproc) '{used=100-$8; printf "Used: %.2f%% | Free: %.2f%% | Total: 100%% (%d Cores)\n", used, $8, c}')\n"

echo -e "Top 5 Processes by CPU Usage: \n$(ps -eo pid,comm,%cpu --sort=-%cpu | awk 'NR==1{printf "%-8s %-20s %s\n", "PID", "COMMAND", "CPU %"} NR>1 && NR<=6{printf "%-8s %-20s %.2f%%\n", $1, $2, $3}')\n"

echo -e "Your memory usage: \n$(free -m | awk 'NR==2{printf "%.2f GB / %.2f GB (%.2f%%)\n", $3/1024, $2/1024, $3*100/$2 }')\n"

echo -e "Top 5 Processes by Memory Usage: \n$(ps -eo pid,comm,rss,%mem --sort=-rss | awk 'NR==1{printf "%-8s %-20s %-12s %s\n", "PID", "COMMAND", "USED", "MEM %"} NR>1 && NR<=6{printf "%-8s %-20s %.2f GB     %.2f%%\n", $1, $2, $3/1048576, $4}')\n"

echo -e "Total disk usage: \n$(df -m --total -x tmpfs -x devtmpfs | awk '/^total/{printf "Used: %.2f GB (%.2f%%) | Free: %.2f GB (%.2f%%) | Total: %.2f GB\n", $3/1024, $3*100/$2, $4/1024, $4*100/$2, $2/1024}')\n"

echo -e "Active Sessions: \n$(who | wc -l) | Users: $(who | awk '{print $1}' | sort -u | tr '\n' ' ')\n"

echo -e "Uptime: \n$(uptime -p | sed 's/up //')\n"

echo -e "Load Average (1m, 5m, 15m): \n$(awk -v c=$(nproc) '{printf "%s | %s | %s [Cores: %d]\n", $1, $2, $3, c}' /proc/loadavg)\n"
