# Open Source Audit Project

## Student Details
* Name:Kanishk Seth 
* Roll Number:24BCE10600
* **Course:** Open Source Software
* **Project Title:** Open Source Audit

---
## Chosen Software
**VLC Media Player**
VLC Media Player is a free and open-source multimedia player developed by the VideoLAN project. It is capable of playing almost all multimedia file formats and streaming protocols without requiring additional codecs.
---

## Project Overview
This project presents a detailed analysis of VLC Media Player as an open-source software system. It explores its origin, licensing model, ethical implications, Linux integration, and its role in the broader FOSS ecosystem.
Additionally, five shell scripts have been developed and executed on a Linux (WSL Ubuntu) environment to demonstrate practical understanding of Linux commands, automation, and scripting concepts.
---

## Shell Scripts Description
###  Script 1: System Identity Report
* Displays system information such as:
  * Kernel version
  * Current user
  * System uptime
  * Date and time
  * Linux distribution
* Demonstrates use of variables, command substitution, and formatted output.
---
### Script 2: FOSS Package Inspector
* Checks whether VLC is installed on the system
* Displays package details such as version and description
* Uses conditional statements and a case statement for output
* Demonstrates package management using `dpkg`
---
### Script 3: Disk and Permission Auditor
* Analyzes important system directories:
  * `/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`
* Displays:
  * Permissions
  * Owner and group
  * Directory size
* Also checks VLC configuration directory
* Demonstrates loops, conditionals, and text processing
---
### Script 4: Log File Analyzer
* Reads a log file line by line
* Counts occurrences of a specified keyword (default: "error")
* Displays last 5 matching lines
* Demonstrates:
  * While loops
  * Conditional logic
  * File handling
---
###  Script 5: Open Source Manifesto Generator
* Takes user input through interactive prompts
* Generates a personalized open-source philosophy statement
* Saves output into a `.txt` file
* Demonstrates:
  * User input handling
  * String manipulation
  * File writing
---
##  How to Run the Project
### Step 1: Open WSL (Ubuntu)
```bash
wsl
cd oss-project
```
---
### Step 2: Give Execution Permission
```bash
chmod +x *.sh
```
---
### Step 3: Run Scripts
```bash
./script1.sh
./script2.sh
./script3.sh
./script4.sh /var/log/dpkg.log error
./script5.sh
```
---
##  Dependencies
Ensure the following are installed:
###  Update system
```bash
sudo apt update
```
###  Install VLC
```bash
sudo apt install vlc
```
###  Install required utility
```bash
sudo apt install lsb-release
```
---
##  Environment Details
* Platform: Windows Subsystem for Linux (WSL)
* OS: Ubuntu 22.04 LTS
* Shell: Bash
---
##  Key Concepts Used
* Variables and command substitution
* Conditional statements (`if-else`)
* Loops (`for`, `while`)
* Case statements
* File handling and text processing
* Linux commands (`dpkg`, `du`, `ls`, `grep`, `awk`)
---
##  Notes
* All scripts were tested and executed in a WSL-based Linux environment.
* VLC configuration directory behavior may vary in WSL due to limited GUI support.
* Scripts are written with comments for clarity and understanding.
---
##  Conclusion
This project helped in understanding both the philosophical and practical aspects of open-source software. VLC Media Player serves as a strong example of community-driven development and software freedom.
The scripting tasks provided hands-on experience in Linux environments and demonstrated how automation plays a crucial role in system management.
---
##  Repository Structure
```
oss-audit-24BCE10600/
│
├── script1.sh
├── script2.sh
├── script3.sh
├── script4.sh
├── script5.sh
└── README.md



```
