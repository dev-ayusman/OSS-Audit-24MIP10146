# The Open Source Audit — Python (CPython)

## OSS NGMC Capstone Project

| Field       | Details            |
|-------------|-------------------|
| **Student** | [Your Name]       |
| **Roll No** | [Your Roll Number] |
| **Batch**   | [Your Batch]      |
| **Software**| Python (CPython)   |
| **Distro**  | Ubuntu Linux       |

---

## About This Project

This repository contains the capstone project for the **Open Source Software (OSS) NGMC Course**. The project is a structured audit of **Python (CPython)** — one of the most widely-used open source programming languages in the world.

### Why Python?

Python was chosen for this audit because:
- It is one of the **most popular** open source programming languages globally (consistently #1 on TIOBE Index).
- It has a **rich history** rooted in the open source philosophy, dating back to 1991.
- It powers critical infrastructure across web development, data science, AI/ML, automation, and system administration.
- It is licensed under the **Python Software Foundation (PSF) License**, a permissive open source license.
- It has a **vibrant community** with thousands of contributors and the Python Enhancement Proposal (PEP) process for governance.

---

## Repository Structure

```
├── scripts/
│   ├── system_identity_report.sh
│   ├── foss_package_inspector.sh
│   ├── disk_permission_auditor.sh
│   ├── log_file_analyzer.sh
│   └── manifesto_generator.sh
├── report/
│   └── OSS_Capstone_Report.md
├── README.md
└── OSSCapstoneProject.docx.pdf
```

---

## How to Run the Shell Scripts

### Prerequisites
- An **Ubuntu Linux** system (tested on Ubuntu 22.04/24.04)
- Bash shell (default on Ubuntu)

### Step 1: Clone the Repository
```bash
git clone https://github.com/[your-username]/oss-audit-[rollnumber].git
cd oss-audit-[rollnumber]
```

### Step 2: Make All Scripts Executable
```bash
chmod +x scripts/*.sh
```

### Step 3: Run Each Script

#### Script 1 — System Identity Report
```bash
bash scripts/system_identity_report.sh
```
Displays distribution name/version, kernel version, current user, hostname, uptime, date, and the OS license.

#### Script 2 — FOSS Package Inspector
```bash
bash scripts/foss_package_inspector.sh
```
Checks if Python3 is installed on the system, prints its version and package details, and uses a `case` statement to display a description.

#### Script 3 — Disk & Permission Auditor
```bash
bash scripts/disk_permission_auditor.sh
```
Loops through `/etc`, `/var/log`, `/home`, `/usr/bin`, and `/tmp` to report disk usage, permissions, and ownership.

#### Script 4 — Log File Analyzer
```bash
bash scripts/log_file_analyzer.sh /var/log/syslog
```
Pass any log file as an argument. The script reads it line by line and counts occurrences of ERROR, WARNING, INFO, CRITICAL, and DEBUG keywords.

#### Script 5 — Manifesto Generator
```bash
bash scripts/manifesto_generator.sh
```
An interactive script that prompts you for your name, favorite FOSS tool, and beliefs, then generates a personalized "Open Source Manifesto" text file.

---

## Shell Scripting Concepts Used

| # | Concept                  | Used In                        |
|---|--------------------------|--------------------------------|
| 1 | **Variables & Command Substitution** | All scripts (`$(command)`)    |
| 2 | **Conditional Statements (`if/else`)** | Scripts 1, 2, 4             |
| 3 | **`case` Statement**     | Scripts 2, 4                   |
| 4 | **`for` Loop**           | Script 3                       |
| 5 | **`while read` Loop**    | Script 4                       |
| 6 | **User Input (`read`)**  | Script 5                       |
| 7 | **Heredoc (`cat << EOF`)** | Script 5                     |
| 8 | **Command-line Arguments (`$1`)** | Script 4                |

---

## License

This project is submitted as coursework for the OSS NGMC Capstone Project.  
The audited software (Python) is licensed under the [Python Software Foundation License](https://docs.python.org/3/license.html).
