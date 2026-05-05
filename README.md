# Bug Bounty Automation

A professional bug bounty reconnaissance and vulnerability discovery automation repository centered around the `believe.sh` shell script.

This project showcases automated bug bounty workflows for reconnaissance, subdomain enumeration, URL collection, and vulnerability scanning.

---

## 🚀 Project Overview

`believe.sh` is a Bash automation script designed to accelerate early-stage bug bounty reconnaissance. It gathers subdomains, resolves live hosts, discovers open ports, collects URLs from multiple sources, and performs basic vulnerability checks using common security tooling.

The repository is structured for easy review by interviewers and security professionals, with clear documentation, a license, and contribution guidelines.

---

## ✅ Key Features

- Subdomain enumeration with:
  - `findomain-linux`
  - `subfinder`
  - `assetfinder`
  - `amass`
  - `github-subdomains`
  - `puredns`
- Live host resolution via `httpx`
- IP extraction and port scanning with `domaintoip.sh` and `naabu`
- URL collection using `gau`, `waybackurls`, and `ParamSpider`
- URL filtering and vulnerability checks using `uro`, `gf`, `qsreplace`, `freq`, and `nuclei`

---

## 📁 Repository Structure

- `believe.sh` — main automation script
- `README.md` — project documentation and usage instructions
- `CONTRIBUTING.md` — contribution and issue reporting guidelines
- `LICENSE` — open-source MIT license
- `.gitignore` — ignores common temporary and workspace files

---

## 💻 Usage

```bash
cd ~/Desktop/bug-bounty-automation
chmod +x believe.sh
./believe.sh example.com
```

### Example output directories

The script creates a folder structure for each target domain:

- `example.com/`
  - `urls/`
  - `js_files/`
  - `wordlists/`
  - `gf/`
  - `subdomains.txt`
  - `open_ports.txt`
  - `gf_xss.txt`
  - `open_redirection.txt`
  - `cves.txt`
  - `vulnerabilities.txt`

---

## ⚙️ Prerequisites

The script expects the following tools to be installed and available in `PATH`:

- `bash`
- `findomain-linux`
- `subfinder`
- `assetfinder`
- `amass`
- `github-subdomains`
- `puredns`
- `httpx`
- `domaintoip.sh`
- `naabu`
- `gau`
- `waybackurls`
- `python3`
- `ParamSpider`
- `uro`
- `gf`
- `qsreplace`
- `freq`
- `nuclei`

### Required configuration files

The script currently uses several absolute paths, so the following files and directories must exist or be updated before running:

- `/root/resolvers.txt`
- `/root/wordlist/burte_force.txt`
- `/root/wordlist/all.txt`
- `/root/token.txt`
- `/root/config/config.yaml`
- `/root/config.ini`
- `/root/nuclei-templates/redirect.yaml`
- `/root/nuclei-templates/cves`
- `/root/nuclei-templates/vulnerabilities`

---

## ⚠️ Important Notes

- This script is for **authorized security testing only**.
- Do not use it against systems where you do not have permission.
- Keep any API tokens, credentials, and sensitive files secure.
- Review the script and customize paths for your environment before executing.

---

## 🧠 Improvements for production use

Suggested enhancements for future versions:

- add command-line argument validation and help text
- avoid hard-coded `/root` paths and make file paths configurable
- add error handling for missing dependencies and failed commands
- separate enumeration and scanning phases for better control
- output results to a timestamped report file

---

## 🤝 Contribution

See `CONTRIBUTING.md` for details on reporting issues, suggesting improvements, and submitting changes.

---

## 📄 License

This project is licensed under the MIT License. See `LICENSE` for full details.
