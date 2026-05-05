# Bug Bounty Automation

[![License](https://img.shields.io/github/license/aatif1221/bug-bounty-automation?style=flat-square)](LICENSE) [![Issues](https://img.shields.io/github/issues/aatif1221/bug-bounty-automation?style=flat-square)](https://github.com/aatif1221/bug-bounty-automation/issues) [![Top Language](https://img.shields.io/github/languages/top/aatif1221/bug-bounty-automation?style=flat-square)](https://github.com/aatif1221/bug-bounty-automation) [![Repo Size](https://img.shields.io/github/repo-size/aatif1221/bug-bounty-automation?style=flat-square)](https://github.com/aatif1221/bug-bounty-automation) [![Security Policy](https://img.shields.io/badge/security-policy-blue?style=flat-square)](SECURITY.md)

A professional bug bounty reconnaissance automation repository built around the `believe.sh` shell script. Ideal for demonstrating automation, reconnaissance workflow, and security tooling integration in interviews.

---

## 🚀 Project Overview

`believe.sh` is a Bash-based automation script designed to accelerate bug bounty reconnaissance. It automates:

- subdomain enumeration
- live host validation
- port discovery
- URL collection
- basic vulnerability analysis

This repository is organized to make the tool easy to review and extend, with strong documentation and community guidelines.

---

## ✅ What’s Included

- `believe.sh` — primary reconnaissance automation script
- `README.md` — polished project documentation
- `CONTRIBUTING.md` — contribution and issue guidance
- `SECURITY.md` — security reporting and responsible disclosure policy
- `LICENSE` — MIT license
- `CODE_OF_CONDUCT.md` — contributor standards
- `.github/ISSUE_TEMPLATE/bug_report.md` — bug report template
- `.github/PULL_REQUEST_TEMPLATE.md` — PR submission template

---

## ✨ Key Features

- Subdomain discovery using `findomain-linux`, `subfinder`, `assetfinder`, `amass`, `github-subdomains`, and `puredns`
- Live host validation using `httpx`
- IP enumeration and port scanning via `domaintoip.sh` and `naabu`
- URL collection from `gau`, `waybackurls`, and `ParamSpider`
- URL filtering and candidate detection with `uro`, `gf`, `qsreplace`, `freq`, and `nuclei`

---

## 💻 Usage

```bash
cd ~/Desktop/bug-bounty-automation
chmod +x believe.sh
./believe.sh example.com
```

### Expected output structure

The script creates a target directory and saves reconnaissance results in structured files:

- `example.com/subdomains.txt`
- `example.com/open_ports.txt`
- `example.com/urls.txt`
- `example.com/gf_xss.txt`
- `example.com/open_redirection.txt`
- `example.com/cves.txt`
- `example.com/vulnerabilities.txt`

---

## ⚙️ Script Configuration

The current script contains hard-coded paths for tooling and configuration assets. For production use, update those values to match your environment.

Example variables to review inside `believe.sh`:

```bash
resolvers="/root/resolvers.txt"
wordlist="/root/wordlist/burte_force.txt"
```

Also update the following locations if needed:

- `/root/token.txt`
- `/root/config/config.yaml`
- `/root/config.ini`
- `/root/nuclei-templates/redirect.yaml`
- `/root/nuclei-templates/cves`
- `/root/nuclei-templates/vulnerabilities`
- `~/tools/ParamSpider/paramspider.py`

### Recommended configuration improvements

- convert hard-coded paths to environment variables or script arguments
- use local repository directories instead of `/root`
- add a `--target` or `-d` option for domain input
- add a `--config` option for path overrides
- validate required tools before execution

---

## 🧩 Prerequisites

Install the following tools and ensure they are available in `PATH`:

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

The script currently depends on these files:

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

## 🔒 Security and Ethics

This repository is intended for authorized security testing only. Do not run the script against systems where you do not have explicit permission.

If you discover a security problem in this project, follow the process outlined in `SECURITY.md`.

---

## 🤝 Contributing

Contributions are welcome. Please see `CONTRIBUTING.md` for issue reporting, PR guidelines, and project expectations.

---

## 📄 License

This project is licensed under the MIT License. See `LICENSE` for full details.
