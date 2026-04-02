# OSS Audit - Saksham Singh  | 24BAI10949

**Course:** Open Source Software  
**Chosen Software:** Git (Licensed under GPL v2)  
**Submission:** VITyarthi OSS Capstone Project

---

## About This Project

This repository contains all shell scripts and supporting files for the Open Source Audit capstone project. The audit covers Git - its origin story, GPL v2 licence, Linux footprint, FOSS ecosystem, and a comparison with proprietary alternatives. The full written report is submitted separately as a PDF on the VITyarthi portal.

---

## Repository Structure

```
oss-audit-[rollnumber]/
├── script1_system_identity.sh         # System identity welcome screen
├── script2_package_inspector.sh       # FOSS package checker with case statement
├── script3_disk_permission_auditor.sh # Directory permissions & disk usage audit
├── script4_log_analyzer.sh            # Log file keyword counter and viewer
├── script5_manifesto_generator.sh     # Interactive open-source manifesto writer
└── README.md                          # This file
```

---

## Script Descriptions

| # | File | Key Concepts |
|---|------|-------------|
| 1 | `script1_system_identity.sh` | Variables, command substitution `$()`, `uname`, `lsb_release`, `date`, `uptime` |
| 2 | `script2_package_inspector.sh` | `if-else`, `case` statement, `dpkg`/`rpm`, `grep`, `awk`, default arguments |
| 3 | `script3_disk_permission_auditor.sh` | `for` loop, arrays, `ls -ld`, `du -sh`, `awk`, `printf` for aligned output |
| 4 | `script4_log_analyzer.sh` | `while-read` loop, `if-then`, counter variables, `grep -i`, `tail`, retry pattern |
| 5 | `script5_manifesto_generator.sh` | `read` for input, string concatenation, `>` and `>>` file writing, functions |

---

## How to Run

### Prerequisites

- A Linux system (tested on Ubuntu 24.04 LTS)
- Bash 4.0 or higher
- Standard Linux utilities: `awk`, `grep`, `du`, `df`, `ls`, `date`, `uname`, `lsb_release`
- `git` package (for Script 2 default behaviour)

### Setup

```bash
# Clone the repository
git clone https://github.com/[your-username]/oss-audit-[rollnumber].git
cd oss-audit-[rollnumber]

# Make all scripts executable
chmod +x *.sh
```

### Running Each Script

**Script 1 - System Identity Report**  
No arguments required. Displays system info and kernel licence.

```bash
./script1_system_identity.sh
```

**Script 2 - FOSS Package Inspector**  
Pass a package name as the first argument. Defaults to `git` if none is given.

```bash
./script2_package_inspector.sh git
./script2_package_inspector.sh firefox
./script2_package_inspector.sh vlc
```

**Script 3 - Disk and Permission Auditor**  
No arguments required. Audits a predefined list of system directories.

```bash
./script3_disk_permission_auditor.sh
```

**Script 4 - Log File Analyzer**  
Pass a log file path as the first argument, and an optional keyword as the second (defaults to `error`).

```bash
./script4_log_analyzer.sh /var/log/syslog error
./script4_log_analyzer.sh /var/log/auth.log warning
```

**Script 5 - Manifesto Generator**  
Interactive. No arguments. Answer the three prompts and your manifesto is saved to a file.

```bash
./script5_manifesto_generator.sh
```

---

## Dependencies

All dependencies are standard Linux utilities available on any Debian/Ubuntu or RHEL/Fedora system.

- `bash` (version 4.0+)
- `git` - for Script 2 package inspection
- `lsb_release` - for Script 1 distribution detection (`sudo apt install lsb-release`)
- `awk`, `grep`, `cut`, `du`, `ls`, `uname`, `hostname`, `date`, `uptime`, `whoami` - all standard

No external libraries or pip/npm packages are required.

---

## Notes

- Scripts were tested on **Ubuntu 24.04 LTS**.
- Script 4 includes a retry loop: if the log file does not exist or is empty, it will retry up to 3 times before exiting with an error.
- Script 5 saves the manifesto to a file named `manifesto_[username].txt` in the current directory.
- All scripts include inline comments explaining each section.
