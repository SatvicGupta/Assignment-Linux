# Automated Backup Script with Cron and Email Notifications

## 📦 Overview

This project automates the daily backup of application data using a shell script. Backups are created every weekday at 6:00 PM, skipping weekends, and an email is sent to notify of success or failure.

---

## ⚙️ Features

- ✅ Daily backup from `/opt/app/data` to `/backup/appdata/`
- ✅ Skips Saturdays and Sundays
- ✅ Email notification using `mailx` and `sendmail`
- ✅ Logs success or failure to `/var/log/backup_errors.log`
- ✅ Backup file format: `appdata_backup_YYYY-MM-DD.tar.gz`
- ✅ Sets secure file permissions

---

## 🛠️ Setup Instructions

### 1. Install Dependencies

```bash
sudo yum update -y
sudo yum install mailx sendmail cronie git -y
sudo systemctl enable sendmail
sudo systemctl start sendmail
sudo systemctl enable crond
sudo systemctl start crond
