# MySQL Database Capstone Scripts

This repository contains the **5 Bash shell scripts** developed as part of a capstone project on **MySQL Community Edition**, a free and open-source relational database management system under **GNU General Public License v2 (GPLv2)** with commercial licensing options from Oracle.

The scripts inspect Linux system integration with MySQL, analyze installation status, service monitoring, database enumeration, and demonstrate open-source database administration concepts. Written for **Linux** (Ubuntu/Debian-based) but adaptable to other distributions.

---

## Scripts List

| Script | Purpose |
| --- | --- |
| `01_mysql_system_report.sh` | Prints OS, kernel, user, uptime, and date. States that the software under audit is **MySQL Community Edition (GPLv2)**. |
| `02_mysql_package_inspector.sh` | Detects if MySQL Server is installed via `apt`/`rpm`, prints package info, and explains the GPL + commercial licensing model. |
| `03_mysql_service_audit.sh` | Checks MySQL service status (`systemctl`), running processes (`ps aux`), and socket file (`/var/run/mysqld/mysqld.sock`). |
| `04_mysql_db_explorer.sh` | Lists available databases (`SHOW DATABASES;`), shows MySQL client version, and verifies connectivity. |
| `05_mysql_manifesto_generator.sh` | Interactive script that generates a personal **open-source manifesto** about MySQL, database freedom, and educational use. Saves to `mysql_manifesto_$USER.txt`. |

---

## How to Run

1. **Make scripts executable:**

   ```bash
   chmod +x *.sh
   ```

2. **Run each script:**

   ```bash
   ./01_mysql_system_report.sh
   ./02_mysql_package_inspector.sh
   ./03_mysql_service_audit.sh
   ./04_mysql_db_explorer.sh
   ./05_mysql_manifesto_generator.sh
   ```

   **Note for Script 4:** May require MySQL root credentials. Install client first:
   ```bash
   sudo apt install mysql-client
   ```

---

## Dependencies

- **Bash** shell
- **Core Linux tools**: `ls`, `ps`, `grep`, `awk`, `systemctl`
- **Package managers**: `apt`/`dpkg` (Debian/Ubuntu) or `rpm`/`dnf` (RHEL/Fedora)
- **MySQL client** (Script 4 only): `mysql-client` package

**No external packages required** for Scripts 1-3, 5.

---

## Project Context

These scripts support a capstone report that explores:

- **Origin and Philosophy** of MySQL as an open-source RDBMS
- **Licensing model**: GPLv2 Community Edition vs Oracle commercial licensing
- **System Integration**: Installation footprint, service management, processes
- **Educational Value**: Perfect for college DBMS labs and bash scripting practice
- **FOSS vs Proprietary** database system comparison


---

## License

**Scripts**: Educational material for capstone project use.

**MySQL Community Edition** (audited software):
- **GPLv2** for open-source distribution
- Commercial licensing available from Oracle

**More information:**
- https://dev.mysql.com/doc/
- https://www.mysql.com/about/legal/licensing/

---

**Author**: Mihir Rana | CSE AI/ML 2nd Year  
**Purpose**: Open Source Database Audit Capstone Project