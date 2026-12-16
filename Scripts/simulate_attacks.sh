#!/usr/bin/env bash
set -u

TARGET="192.168.236.130"

echo "[1/4] TCP SYN port scan -> triggers SID 9000001"
sudo nmap -sS -T4 -p 22,80,443,1514,1515,8080 "$TARGET"

echo "[2/4] Cleartext HTTP SQLi probe (requires listener on port 80) -> triggers SID 9000002"
curl -s --max-time 3 "http://$TARGET/?id=1'%20OR%201=1--" >/dev/null 2>&1 || true

echo "[3/4] Plain HTTP sent to HTTPS port 443 -> triggers protocol mismatch (86601)"
curl -s --max-time 3 "http://$TARGET:443" >/dev/null 2>&1 || true

echo "[4/4] Invalid SSH user probe -> triggers Wazuh host rules 5710 / 5503"
for u in invaliduser fakeadmin; do
  ssh -o StrictHostKeyChecking=no -o NumberOfPasswordPrompts=1 -o ConnectTimeout=3 "${u}@${TARGET}" </dev/null >/dev/null 2>&1 || true
done

echo "Done. Check Wazuh Threat Hunting (Last 15 minutes)."