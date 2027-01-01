# OnMyPort CLI & Network Diagnostic Scripts

Lightweight, zero-dependency PowerShell & Bash scripts for checking listening TCP ports, testing SSL/TLS 1.3 certificate expiration, and diagnosing CGNAT / DS-Lite port forwarding issues.

**Live Web Tools (Zero Logs):**
- **Open Port Checker:** [onmyport.com](https://onmyport.com)
- **SSL Certificate & TLS 1.3 Checker:** [onmyport.com/tools/ssl-checker](https://onmyport.com/tools/ssl-checker)
- **SSL Expiry Checker:** [onmyport.com/tools/ssl-expiry-checker](https://onmyport.com/tools/ssl-expiry-checker)
- **What Is My IP (CGNAT Check):** [onmyport.com/tools/my-ip](https://onmyport.com/tools/my-ip)

---

## 1. Windows PowerShell: Check Listening & Remote TCP Ports (`check-port.ps1`)

Inspects whether a port is bound locally (`0.0.0.0` vs `127.0.0.1`) and tests external TCP reachability.

```powershell
.\check-port.ps1 -TargetHost "example.com" -Port 443
```

To verify external reachability from outside your LAN/router NAT, run the live probe at **[onmyport.com](https://onmyport.com)**.

---

## 2. Linux / macOS: Check SSL Expiry & TLS 1.3 Chain (`check-ssl.sh`)

Uses `openssl` to print exact `notBefore`, `notAfter`, days remaining, Subject Alternative Names (SANs), and TLS protocol support:

```bash
chmod +x check-ssl.sh
./check-ssl.sh example.com 443
```

Need a quick browser-based X.509 chain audit? Use **[onmyport.com/tools/ssl-checker](https://onmyport.com/tools/ssl-checker)**.

---

## 3. Troubleshooting CGNAT & DS-Lite

If your router port forwarding is configured correctly for Minecraft (`25565`), Plex (`32400`), or HTTP (`8080`) but external scans show **FILTERED**, your ISP may be using Carrier-Grade NAT (`100.64.0.0/10`) or DS-Lite.

Read the full troubleshooting guide: [How to Fix Port Forwarding on CGNAT & DS-Lite](https://onmyport.com/blog/fix-port-forwarding-cgnat-ds-lite).

---

## License

MIT License — see [LICENSE](./LICENSE).
