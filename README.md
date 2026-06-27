# 💀 Project Zenith: Automated Cyber Security & Linux Workspace Engineering 💀

Welcome to **Project Zenith**, a specialized repository dedicated to defensive automation, adversarial simulation, and system integrity monitoring using Linux Bash scripting. Developed under the isolation protocols of the **Aloka Syndicate**.

---

## 📂 Repository Architecture & Core Tools

### 1. 🕵️‍♂️ Backdoor Account Detector (`backdoor_detector.sh`)
* **Type:** Defensive Security / Incident Response
* **Functionality:** Scans the designated user identification configuration database (`passwd`) for unauthorized accounts holding root privileges (`UID 0`) while masquerading under non-root identifiers.
* **Outputs:** Real-time terminal alerts using high-visibility ANSI color coding and structural mapping, alongside persistent tracking to `backdoor_alerts.log`.

### 2. 🔑 Brute Force Attack Simulator (`brute_force.sh`)
* **Type:** Adversarial Emulation / Password Strength Auditing
* **Functionality:** Models automated dictionary attacks by iteratively parsing a password library (`password_list.txt`) to test system resilience against targeted authentication string matches.
* **Target Parameters:** Configured to identify administrative credential patterns (e.g., targeted strings such as "killer").

### 3. 🌐 Stealth Network Scanner (`network_scanner.sh`)
* **Type:** Network Reconnaissance & Asset Discovery
* **Functionality:** Sequentially audits designated network subnet scopes (default range: `192.168.1.1` to `192.168.1.5`) via automated echo requests.
* **Optimization:** Leverages standard output and standard error silencing (`> /dev/null 2>&1`) to execute scans quietly without terminal clutter.

### 4. 🩺 System Health Auto-Healer (`system_health_auto_healer.sh`)
* **Type:** Automated Redundancy & Self-Healing Architecture
* **Functionality:** Operated via the `[ALOKA SYNDICATE CAT FISH] MANAGER`, this module monitors the active presence of mission-critical system configurations or logs. If a deletion or disruption event is detected, it triggers immediate file reconstruction using low-level initialization protocols.

---

## 🛠️ Deployment & Execution Instructions

To execute any security module within this framework, clone the repository, ensure proper execution permissions are assigned, and run the target script from your Linux environment:

```bash
# Clone the repository
git clone [https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git](https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git)
cd YOUR_REPO_NAME

# Grant executable permissions to all shell scripts
chmod +x *.sh

# Execute a desired security module (e.g., the Backdoor Detector)
./backdoor_detector.sh
