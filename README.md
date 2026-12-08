# simple_automation: Bash Recon and XSS Candidate Pipeline

A Bash script that automates the first stage of web application testing: it takes a list of subdomains and produces live hosts, crawled endpoints, archived URLs, IPs, open ports and reflected-XSS candidates.

> **Use only on targets you are authorised to test** (your own lab, or bug bounty programs whose scope allows it).

## Pipeline

| Stage | Tool | Output file |
|---|---|---|
| 1. Find live hosts | `httpx` | `livesubdomains.txt` |
| 2. Crawl endpoints | `katana` | `KatanaResult.txt` |
| 3. Collect archived URLs | `waybackurls` | `waybackurls.txt` |
| 4. Resolve IPs | `dnsx` | `ip.txt` |
| 5. Scan top 1,000 ports | `naabu` | `ipwithports.txt` |
| 6. Extract URLs with parameters | `grep` regex | `ok.txt` |
| 7. Find XSS-prone parameters | `gf xss` | `xss.txt` |
| 8. Test reflection | `qsreplace` + `ffuf` | `final_xss.txt`, `reflect_200_xss.txt` |

An optional `nuclei` stage is included in the script but commented out.

## Requirements
Kali Linux or another Linux with Go tools installed:
`httpx`, `katana`, `waybackurls`, `dnsx`, `naabu`, `gf` (with xss patterns), `qsreplace`, `ffuf`.

## Usage
```bash
# urls.txt = one subdomain per line
chmod +x automation.sh
./automation.sh
```

## Notes
- The results are *candidates*. Every hit must be verified manually (for example in Burp Suite) before reporting.
- Stage 8 reads `paramresult.txt`, which must be produced beforehand (for example with ParamSpider).
