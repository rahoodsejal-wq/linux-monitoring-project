# Linux Server Health Monitoring & Alert System

##  Project Overview

The Linux Server Health Monitoring & Alert System is a Bash scripting project that automates server health monitoring on Linux systems. The project collects CPU usage, memory usage, disk usage, system uptime, and service status, then stores the information in log files while generating alerts whenever resource utilization exceeds predefined thresholds.

This project demonstrates Linux administration, shell scripting, automation, logging, and version control using Git and GitHub.

---

##  Features

* CPU Usage Monitoring
* Memory Usage Monitoring
* Disk Usage Monitoring
* System Uptime Monitoring
* Service Status Monitoring
* Threshold-Based Alert System
* Automated Log Generation
* Cron Job Automation
* Modular Bash Scripts
* Git Version Control

---

##  Technologies Used

* Linux (Ubuntu)
* Bash Scripting
* Cron
* Git
* GitHub

---

##  Project Structure

```
linux-monitoring-project/
│
├── scripts/
│   ├── monitor.sh
│   ├── cpu_check.sh
│   ├── memory_check.sh
│   ├── disk_check.sh
│   ├── uptime_check.sh
│   ├── service_check.sh
│   └── alert_check.sh
│
├── logs/
│   ├── system_health.log
│   └── alerts.log
│
├── reports/
│
├── README.md
└── .gitignore
```

---

##  Installation

Clone the repository:

```bash
git clone https://github.com/rahoodsejal-wq/linux-monitoring-project.git
```

Move into the project directory:

```bash
cd linux-monitoring-project/scripts
```

Provide execute permission:

```bash
chmod +x *.sh
```

Run the monitoring script:

```bash
./monitor.sh
```

---

##  Sample Output

```
=================================
Date: Tue Jun 17 14:45:20 IST

CPU Usage: 8%
Memory Usage: 36%
Disk Usage: 18%
Uptime: up 3 hours, 42 minutes
cron Service: Running
```

Sample Alert:

```
[Tue Jun 17 14:50:12 IST] ALERT: CPU Usage High (91%)
[Tue Jun 17 14:50:12 IST] ALERT: Memory Usage High (85%)
```

---

## Cron Automation

Example cron job:

```bash
*/5 * * * * /home/username/linux-monitoring-project/scripts/monitor.sh
```

This executes the monitoring script every five minutes.

---

##  Author

Sejal Rahood

