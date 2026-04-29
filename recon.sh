#!/bin/bash
TARGET=$1
OUTDIR="recon_results/$TARGET/$(date +%Y%m%d_%H%M%S)"
mkdir -p "$OUTDIR"

echo "[*] Starting recon on: $TARGET"
echo "[*] Results saved to: $OUTDIR"

echo "[*] Running Subfinder..."
subfinder -d "$TARGET" -o "$OUTDIR/subdomains_subfinder.txt" -silent 2>/dev/null

echo "[*] Fetching subdomains from HackerTarget..."
curl -s "https://api.hackertarget.com/hostsearch/?q=$TARGET" \
  | cut -d',' -f1 | sort -u > "$OUTDIR/subdomains_hackertarget.txt"

echo "[*] Merging subdomains..."
cat "$OUTDIR/subdomains_subfinder.txt" "$OUTDIR/subdomains_hackertarget.txt" 2>/dev/null \
  | sort -u > "$OUTDIR/all_subdomains.txt"
echo "[*] Found $(wc -l < "$OUTDIR/all_subdomains.txt") unique subdomains"

echo "[*] Running Httprobe..."
cat "$OUTDIR/all_subdomains.txt" | httprobe -c 50 > "$OUTDIR/live_hosts.txt"
echo "[*] Found $(wc -l < "$OUTDIR/live_hosts.txt") live hosts"

echo "[*] Running Nmap..."
nmap -iL "$OUTDIR/live_hosts.txt" -F -oN "$OUTDIR/nmap_results.txt" 2>/dev/null

echo "[+] Done! Results in: $OUTDIR"
echo "    Subdomains : $OUTDIR/all_subdomains.txt"
echo "    Live hosts : $OUTDIR/live_hosts.txt"
echo "    Nmap scan  : $OUTDIR/nmap_results.txt"
