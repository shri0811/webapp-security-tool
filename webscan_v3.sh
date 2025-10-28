#!/bin/bash
# ==============================================
# WEB APPLICATION SECURITY TEST TOOL
# ==============================================
# Author: Riddhi Singh
# Date: $(date)
# ==============================================

echo "==============================================="
echo "        WEB APPLICATION SECURITY TOOL          "
echo "           CREATED BY RIDDHI SINGH             "
echo "==============================================="

read -p "Enter target domain (e.g. vulnweb.com): " domain
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p ~/Desktop/results/${domain}_${timestamp}
cd ~/Desktop/results/${domain}_${timestamp} || exit

echo "[1] Checking DMARC Record..."
dig TXT _dmarc.$domain > dmarc.txt
if grep -q "NXDOMAIN" dmarc.txt; then
    dmarc_result="No DMARC record found"
    echo "[-] $dmarc_result"
else
    dmarc_result="DMARC record found (saved in dmarc.txt)"
    echo "[+] $dmarc_result"
fi

echo "[2] Running Subdomain Enumeration..."
subfinder -d $domain -silent -o subdomains.txt
sub_count=$(wc -l < subdomains.txt)
echo "[+] Found $sub_count subdomains. Saved to subdomains.txt"

echo "[3] Checking Live Subdomains..."
cat subdomains.txt | httpx -status-code -title -web-server -o live_subs.txt >/dev/null 2>&1
live_count=$(wc -l < live_subs.txt)
echo "[+] Found $live_count live subdomains. Saved to live_subs.txt"

echo "[4] Running Directory Bruteforce..."
dirsearch -u http://$domain -e php,html,txt -o dirsearch.txt >/dev/null 2>&1
echo "[+] Directory search complete. Results saved to dirsearch.txt"

echo "[5] Running Nikto Vulnerability Scan..."
nikto -h http://$domain -o nikto.txt >/dev/null 2>&1
echo "[+] Nikto scan done. Results saved to nikto.txt"

echo "[6] Gathering Historical URLs..."
echo $domain | waybackurls > wayback.txt
wayback_count=$(wc -l < wayback.txt)
echo "[+] Found $wayback_count historical URLs. Saved to wayback.txt"

echo "[7] Running Full Nmap Port Scan..."
nmap -A -p- $domain -oN nmap.txt >/dev/null 2>&1
echo "[+] Nmap scan completed. Results saved to nmap.txt"

echo
echo "==============================================="
echo "               SCAN SUMMARY                   "
echo "==============================================="
{
    echo "Domain: $domain"
    echo "Scan Date: $(date)"
    echo "-----------------------------------------------"
    echo "DMARC Check: $dmarc_result"
    echo "Subdomains Found: $sub_count"
    echo "Live Subdomains: $live_count"
    echo "Wayback URLs Found: $wayback_count"
    echo "-----------------------------------------------"
    echo "Directory Results: dirsearch.txt"
    echo "Nikto Results: nikto.txt"
    echo "Nmap Results: nmap.txt"
    echo "==============================================="
} > summary_report.txt

cat summary_report.txt
echo "Results saved in: ~/Desktop/results/${domain}_${timestamp}"
echo "==============================================="
echo "Scan Complete for: $domain"
echo "==============================================="
