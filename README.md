# AI-Assisted Automated Recon Tool

An automated website reconnaissance bash script designed with the help of AI (Claude) for subdomain discovery, live host probing, and port scanning.

> **For Educational Purposes Only — Authorized Lab Environment**

---

## 📌 Description

`recon.sh` is a bash script that automates the reconnaissance phase of penetration testing. It chains multiple tools together to discover subdomains, probe for live hosts, and scan open ports — all while saving results in an organized folder structure.

This tool was developed as part of **Assessment 10B** at **Anonymous India Cyber Defence Academy**.

---

## 🛠️ Tools Used

| Tool | Purpose |
|------|---------|
| Subfinder | Passive subdomain enumeration |
| HackerTarget API | Subdomain discovery via DNS search |
| Httprobe | Probing subdomains for live HTTP/HTTPS hosts |
| Nmap | Port scanning on live hosts |

---

## 📦 Installation

### Install required tools:
```bash
sudo apt update
sudo apt install subfinder amass httprobe nmap -y
```

### Clone this repository:
```bash
git clone https://github.com/sayuj5/ai-recon-tool.git
cd ai-recon-tool
chmod +x recon.sh
```

---

## 🚀 Usage

```bash
./recon.sh <target-domain>
```

### Example:
```bash
./recon.sh hackerone.com
```

---

## 📁 Output Structure

Results are saved in an organized folder structure:

```
recon_results/
└── hackerone.com/
    └── 20260429_173625/
        ├── subdomains_subfinder.txt     # Results from Subfinder
        ├── subdomains_hackertarget.txt  # Results from HackerTarget API
        ├── all_subdomains.txt           # Merged & deduplicated subdomains
        ├── live_hosts.txt               # Live HTTP/HTTPS hosts
        └── nmap_results.txt             # Nmap port scan results
```

---

## ⚙️ How It Works

1. **Subfinder** runs passive subdomain enumeration using multiple sources
2. **HackerTarget API** fetches additional subdomains via DNS search
3. All subdomains are **merged and deduplicated** into one list
4. **Httprobe** probes every subdomain to find live web hosts
5. **Nmap** performs a fast port scan (`-F`) on all live hosts
6. All results are saved in a timestamped folder

---

## 🤖 AI Prompts Used

This tool was designed with the help of Claude AI. Key prompts used:

- *"Write a bash script that automates subdomain discovery using subfinder and amass, then probes live hosts with httprobe and scans ports with nmap"*
- *"Add functionality to save results in an organized folder structure with timestamps"*
- *"Subfinder is returning 0 results — suggest alternative subdomain sources that work without API keys"*
- *"Update the script to use HackerTarget API for subdomain discovery using curl"*
- *"Add error handling and subdomain count output to the script"*

---

## 📋 Sample Results

**Target:** hackerone.com

```
[*] Starting recon on: hackerone.com
[*] Results saved to: recon_results/hackerone.com/20260429_173625
[*] Running Subfinder...
[*] Fetching subdomains from HackerTarget...
[*] Merging subdomains...
[*] Found 11 unique subdomains
[*] Running Httprobe...
[*] Found 20 live hosts
[*] Running Nmap...
[+] Done! Results in: recon_results/hackerone.com/20260429_173625
```

---

## ⚠️ Legal Disclaimer

This tool is intended **strictly for educational purposes** and authorized security testing only. Always obtain explicit written permission before running reconnaissance against any target. Unauthorized scanning may be illegal under computer crime laws in your jurisdiction.

The author and Anonymous India Cyber Defence Academy are not responsible for any misuse of this tool.

---

## 👤 Author

**Sayuj Sur**
- University: JIS University
- Major: Computer Science (Cyber Security)
- Academy: Anonymous India Cyber Defence Academy
- GitHub: [@sayuj5](https://github.com/sayuj5)

---

## 📄 License

This project is for educational use only as part of cybersecurity training coursework.
