# Bug Bounty Automation

This repository contains **believe.sh**, a bug bounty automation shell script for reconnaissance and vulnerability analysis.

## About

The script performs: 
- Subdomain enumeration using `findomain`, `subfinder`, `assetfinder`, `amass`, `github-subdomains`, and `puredns`
- Live host resolution using `httpx`
- IP discovery and port scanning with `domaintoip.sh` and `naabu`
- URL collection using `gau`, `waybackurls`, and `ParamSpider`
- Filtered payload generation and vulnerability checks using `gf`, `qsreplace`, `freq`, and `nuclei`

## Usage

```bash
cd ~/Desktop/bug-bounty-automation
chmod +x believe.sh
./believe.sh example.com
```

## Requirements

The script assumes the following tools are installed and accessible in `PATH`:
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
- `python3` and `ParamSpider`
- `uro`
- `gf`
- `qsreplace`
- `freq`
- `nuclei`

Additional required files and directories: 
- `/root/resolvers.txt`
- `/root/wordlist/burte_force.txt`
- `/root/wordlist/all.txt`
- `/root/token.txt`
- `/root/config/config.yaml`
- `/root/config.ini`
- `/root/nuclei-templates/redirect.yaml`
- `/root/nuclei-templates/cves`
- `/root/nuclei-templates/vulnerabilities`

## Notes

- The script is intended for authorized security testing only.
- Keep all API tokens and credentials secret.
- Review and customize paths before using on a target.
