# devops-zero-to-hero
My Cloud and DevOps learning journey from scratch


## What I Learned (In-Depth Overview)

This repository reflects key concepts, workflows, and under-the-hood mechanisms learned about "Git & GitHub". I learned beyond basic commands, covering fundamental architecture, local tracking, branching strategies, and open-source contribution best practices.

---

### 1. Core Git Fundamentals & Local Workflow

Git is a distributed Version Control System (VCS) that acts like a checkpoint system for code bases, allowing developers to track history, rewind changes, and collaborate efficiently without breaking production.

* **Tracking Lifecycle (Working Directory → Staging Area → Repository):**
  * **Working Directory:** Where raw code modifications occur.
  * **Staging Area (`git add`):** Prepares specific file snapshots before committing.
  * **Local Repository (`git commit`):** Permanently records changes into Git's internal database.

* **Atomic Commits:** A best practice of grouping small, logical units of work into individual commits with descriptive, imperative commit messages (e.g., `Add user authentication module`).

* **Ignoring Files (`.gitignore` & `.gitkeep`):**
  * `.gitignore` prevents sensitive data (like `.env`) or heavy build files (like `node_modules/`) from being tracked.
  * `.gitkeep` ensures Git tracks empty directories when necessary.

---

### 2. Deep Dive: How Git Works Under the Hood

Git operates as a content-addressable storage system that stores project snapshots through SHA-1/SHA-256 hashes rather than raw file diffs.

* **The Three Core Git Objects:**
  * **Blob (Binary Large Object):** Stores raw file contents (data without metadata or file names).
  * **Tree Object:** Holds directory structure, file names, permissions, and references to blobs or sub-trees.
  * **Commit Object:** Contains references to a top-level Tree, parent commit SHA hashes, author/committer metadata, and commit messages.

* **Porcelain vs. Plumbing Commands:**
  * **Porcelain Commands:** High-level user commands used daily (`git add`, `git commit`, `git status`).
  * **Plumbing (Gardening) Commands:** Low-level commands that manipulate Git internals directly (`git hash-object`, `git update-index`, `git cat-file`).

---

### 3. Branching, Merging & Conflict Resolution

Branches represent independent, non-destructive development environments. The `HEAD` pointer simply tracks the current active branch tip.


* **Merging Strategies:**
  * **Fast-Forward Merge:** Moves the target branch pointer directly forward when no divergent commits exist on the base branch.

  * **3-Way Merge (Not Fast-Forward):** Combines divergent branches by creating an explicit merge commit.

* **Handling Merge Conflicts:**
  * Occurs when two branches modify the exact same lines in a file.
  * Resolved manually by evaluating `<<<<<<< HEAD` (current state) vs `>>>>>>> branch-name` (incoming changes), choosing the correct code, and finalizing with a commit.

---



### 4. Advanced Workflows: Stashing, Releasing & Rebasing

* **Git Stash (`git stash`):** Temporarily shelves uncommitted changes to a dirty working directory so you can switch branches cleanly, then apply (`git stash apply`) or pop (`git stash pop`) them later.

* **Git Rebase (`git rebase`):** Rewrites commit history by moving the base of a feature branch to the tip of another, producing a clean, linear project history without extra merge commits.

* **Git Reflog (`git reflog`):** Tracks every reference change across local branches, providing a safety net to recover lost commits, broken resets, or deleted branches.

* **Tags (`git tag`):** Labels specific commit points in history—typically used to mark semantic release versions (e.g., `v1.0.0`).

---

### 5. Remote Collaboration & Open Source Best Practices

* **Connecting to Remote Repositories:** Using SSH Keys (`ssh-keygen`) for secure, passwordless communication with remote platforms like GitHub.

* **Upstream Tracking (`git push -u origin <branch>`):** Links local branches to remote branches for streamlined `git push` and `git pull` execution.

* **Open Source Etiquette:**
  * Always **communicate first** (via issues/discussions) before opening pull requests (PRs).
  * Focus on adding genuine functional value, fixing bugs, or adding unit tests rather than submitting trivial documentation/typo fixes.
  * Fork the original repo, work on a dedicated feature branch, and submit a well-documented PR with detailed pull request descriptions.







## 6. Networking Essentials for DevOps & Cloud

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