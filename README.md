Docker Health & Backup Monitor

A lightweight Bash utility designed to automate routine maintenance for Docker-based environments. This tool is part of my personal infrastructure management workflow.

Features:
Service Status Verification: Checks if the Docker daemon is active.
Container Auditing: Logs currently running containers and their uptime.
Automated Backup: Compresses critical application data into timestamped archives.
Health Logging: Maintains a persistent log file for auditing system stability.

How to run?
1.Clone repositroy: 
git clone https://github.com/MarcelCzekala/docker-monitor-tool.git
cd docker-monitor-tool

2.Make the script executable:
chmod +x monitor_docker.sh

3.Run the monitor:
./monitor_docker.sh

4.View the generated report:
cat container_health.log

