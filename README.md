# Wazuh & Suricata Home SOC Lab

Hands-on network and host detection lab running on VMware Workstation Pro over a Host-only subnet (`192.168.236.0/24`).

## Lab Setup
- **Attacker / Probing VM (`Kali-Linux`):** `192.168.236.128`
- **SIEM & NIDS VM (`wazuh-server`):** `192.168.236.130`, running Wazuh (Manager, Indexer, Dashboard) and Suricata (`ens34` -> `/var/log/suricata/eve.json`)

## Verified Detections
- **TCP SYN Port Scan (`nmap -sS`):** Custom Suricata rule `SID 9000001` (`CUSTOM Nmap TCP SYN Port Scan Detected`) surfaced in Wazuh Threat Hunting (`86601`).
- **HTTP SQL Injection Probe (`OR 1=1`):** Custom Suricata rule `SID 9000002` (`CUSTOM HTTP SQL Injection Probe Detected`) surfaced in Wazuh Threat Hunting (`86601`).
- **Cleartext HTTP / Protocol Mismatch:** Default Suricata/Wazuh rules (`86601`, e.g., `ET INFO Python SimpleHTTP ServerBanner`).
- **Failed SSH / PAM Auth:** Wazuh host rules `5710` (`sshd: Attempt to login using a non-existent user`) and `5503` (`PAM: User login failed.`).

## Learning Roadmap (Component by Component)
1. **Suricata Rule Syntax & `eve.json`:** How `flags`, `threshold`, `http.uri`, `sid`, and `flow` events are structured.
2. **Wazuh Ingestion & Rules:** How `/var/log/suricata/eve.json` and host logs (`sshd`/`PAM`) map to Wazuh rule IDs and levels.
3. **Timestamps & Timezones:** Why `eve.json` logs `+0000` (UTC) while dashboards/VMs may display different offsets.