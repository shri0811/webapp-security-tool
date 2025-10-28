# WEB APPLICATION SECURITY TEST TOOL

**Author:** Riddhi Singh

---

## Overview

This is a simple, automated **Bash** tool for web application reconnaissance and vulnerability assessment. It guides users through major phases of web security testing — starting from DNS and subdomain reconnaissance, to vulnerability and port scanning — saving all outputs and a summary report for easy review and submission.

### Key Features
- Checks DMARC record for email spoofing protection  
- Enumerates subdomains using `subfinder`  
- Detects live subdomains using `httpx`  
- Performs directory brute-forcing with `dirsearch`  
- Runs `nikto` vulnerability scans  
- Extracts historical URLs using `waybackurls`  
- Performs full port and service scans with `nmap`  
- Automatically saves a clean summary report and all raw output

---

## Usage Instructions

1. Save the script as `webscan.sh` (or choose a different name).
2. Make it executable:

```bash
chmod +x webscan.sh
```

3. Run the tool:

```bash
./webscan.sh
```

4. When prompted, enter the target domain (for example: `vulnweb.com` or `testphp.vulnweb.com`).
5. Wait for all steps to complete and for the **Scan Complete** message to appear.
6. All results and a summary report are created in:

```
~/Desktop/results/<target_domain>_<timestamp>/
```

7. Open the `summary_report.txt` or any individual output file for review.

---

## Example Output (Sample Workflow)

- `[1] Checking DMARC Record...`  
- `[2] Running Subdomain Enumeration...`  
- `[+] Found 16 subdomains. Saved to subdomains.txt`  
- `[3] Checking Live Subdomains...`  
- `[+] Found 10 live subdomains. Saved to live_subs.txt`  
- `[7] Running Full Nmap Port Scan...`  
- `Scan Complete for: vulnweb.com`

All raw data and the summary report are stored in the results subfolder.

---

## Dependencies

Ensure the following tools are installed on your Kali Linux or preferred system:

- `dig` (from `dnsutils`)  
- `subfinder`  
- `httpx`  
- `dirsearch`  
- `nikto`  
- `waybackurls`  
- `nmap`

Install them via your package manager (`apt`), `pip`, or `go` as required.

---

## Customization & Submission

- The tool asks for the domain on each run — there is no need to edit the script to change the target.
- To submit: compress the script (`webscan.sh`) and include this `README.md`.
- You may use, modify, and share the tool for learning, demonstrations, or personal security projects. Respect applicable laws and obtain permission before testing systems you do not own.

---

## Contact

**Developed by:** Riddhi Singh

If you have issues or suggestions, please raise an issue on the platform where this tool is hosted or contact the author directly.

---