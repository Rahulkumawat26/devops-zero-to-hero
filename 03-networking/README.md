## 1. Networking Essentials for DevOps & Cloud

Networking is the foundational backbone of cloud infrastructure. Understanding how data travels, how IP addresses are structured, and how access controls work is essential for managing virtual networks like AWS VPCs.

### Core Concepts & Protocols
* **IP Addressing (IPv4 vs. IPv6):**
  * **Public IP:** Globally unique and routable over the internet (e.g., exposed EC2 web servers).
  * **Private IP:** Used exclusively within an isolated internal network (e.g., database instances inside private subnets).
* **CIDR Notation (Classless Inter-Domain Routing):**
  * Expresses IP ranges using subnet masks (e.g., `10.0.0.0/16` gives 65,536 IPs; `10.0.1.0/24` gives 256 IPs).
  * Fundamental for carving out custom Virtual Private Clouds (VPCs) and Subnets in AWS.

### Critical DevOps Ports & Protocols
| Protocol | Port | Description / Use Case |
| :--- | :--- | :--- |
| **SSH** | `22` | Secure remote terminal login to Linux servers |
| **DNS** | `53` | Translates human-readable domain names to IP addresses |
| **HTTP** | `80` | Standard unencrypted web traffic |
| **HTTPS** | `443` | Encrypted web traffic (SSL/TLS) |
| **MySQL / Postgres** | `3306` / `5432` | Internal database connections |

### OSI vs. TCP/IP Model (Key Layers)
* **Layer 3 (Network Layer):** Handles packet routing using IP addresses.
* **Layer 4 (Transport Layer):** Manages end-to-end communication via **TCP** (reliable, connection-oriented) or **UDP** (fast, stateless).
* **Layer 7 (Application Layer):** Protocols like HTTP, HTTPS, and SSH interacting directly with software applications.

### Essential Linux Networking Commands
* `ip a` / `ifconfig` — Inspect local network interfaces and IP configurations.
* `ping <host>` — Test connectivity and latency to a remote server.
* `nslookup <domain>` / `dig <domain>` — Query DNS servers for domain name resolution.
* `traceroute <host>` — Trace the path and intermediate hops packets take to reach a destination.
* `netstat -tuln` / `ss -tuln` — View active listening ports and network connections on the host.