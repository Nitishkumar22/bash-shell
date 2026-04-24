# 🐚 Shell Script Commands Cheat Sheet

## 📁 File & Directory Management

* `ls` → List files
* `ls -la` → List all files (including hidden) with details
* `cd <dir>` → Change directory
* `cd ..` → Go one level up
* `pwd` → Print current working directory
* `mkdir <dir>` → Create directory
* `rm <file>` → Delete file
* `rm -rf <dir>` → Delete directory (⚠️ use carefully)
* `cp <src> <dest>` → Copy file
* `mv <src> <dest>` → Move/rename file
* `touch file.txt` → Create empty file
* `tree` → Show directory structure

---

##  Search & Find

* `grep "text" file.txt` → Search text in a file
* `grep -r "text" .` → Search recursively
* `find . -name "file.txt"` → Find file by name
* `locate file.txt` → Quick search (if available)

---

##  File Viewing & Editing

* `cat file.txt` → Show file content
* `less file.txt` → Scrollable file view
* `head file.txt` → First 10 lines
* `tail file.txt` → Last 10 lines
* `tail -f file.txt` → Live log monitoring
* `nano file.txt` → Simple editor
* `vim file.txt` → Advanced editor

---

##  System & Process

* `top` → Show running processes (real-time)
* `ps aux` → List all processes
* `kill <pid>` → Kill a process
* `df -h` → Disk usage
* `du -sh *` → Folder sizes
* `free -h` → Memory usage

---

##  Networking

* `ping google.com` → Check connectivity
* `curl <url>` → Fetch data from URL
* `wget <url>` → Download file
* `ip a` → Show IP address

---

##  Permissions & Environment

* `chmod +x file.sh` → Make script executable
* `chmod 755 file.sh` → Set permissions
* `chown user:file file.sh` → Change ownership
* `export VAR=value` → Set environment variable
* `env` → Show environment variables

---

## Productivity Shortcuts

* `clear` → Clear terminal
* `history` → Show command history
* `!!` → Repeat last command
* `!n` → Run nth command from history
* `Ctrl + R` → Search history
* `Ctrl + C` → Stop running command
* `Ctrl + Z` → Pause process

---

##  Useful Command Combos

```bash
ls -la | grep ".sh"
# Find all shell scripts

ps aux | grep bash
# Find bash processes

du -sh * | sort -h
# Sort folders by size
```

---

##  Shell Info

* `echo $0` → Current shell
* `which bash` → Path of bash
* `which zsh` → Path of zsh

---

##  Tips

* Always quote variables: `"${VAR}"`
* Use `man <command>` for help
* Use `--help` flag for quick usage

---
