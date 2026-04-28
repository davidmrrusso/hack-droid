# 📦 Hack-Android Installation Guide

Complete installation instructions for setting up Hack-Android Framework.

---

## 🚀 Quick Install (3 steps, 2 minutes)

### Step 1: Enter the directory
```bash
cd hack-android
```

### Step 2: Make scripts executable
```bash
chmod +x hack-android.sh
chmod +x modules/*.sh
```

### Step 3: Run the framework
```bash
sudo ./hack-android.sh
```

**Done!** The tool will check dependencies and auto-install missing ones.

---

## 📋 Prerequisites Checklist

- [ ] Running Kali Linux or similar (Ubuntu/Debian also work)
- [ ] Sudo/root access
- [ ] Internet connection
- [ ] At least 2GB RAM
- [ ] 500MB free disk space

---

## 🔧 Manual Installation (if needed)

### Option A: Complete Setup (Recommended for first time)

```bash
# 1. Update system
sudo apt-get update
sudo apt-get upgrade -y

# 2. Install Metasploit Framework
sudo apt-get install -y metasploit-framework

# 3. Install APKTool
sudo apt-get install -y apktool

# 4. Install Java (if not present)
sudo apt-get install -y default-jdk

# 5. Install additional tools
sudo apt-get install -y zipalign
sudo apt-get install -y android-framework-res
sudo apt-get install -y adb

# 6. Verify installation
which msfvenom
which apktool
which java
which zipalign
```

### Option B: Minimal Setup (Only essentials)

```bash
sudo apt-get install -y \
    metasploit-framework \
    apktool \
    default-jdk \
    zipalign
```

---

## ✅ Verify Installation

### Check individual tools

```bash
# Check Metasploit
msfvenom -p list 2>/dev/null | head -5

# Check APKTool
apktool --version

# Check Java
java -version

# Check Zipalign
zipalign -v

# Check Android tools
aapt --version (or aapt2 --version)
```

### Run the framework's self-check

```bash
sudo ./hack-android.sh
# Select option 4 (System status)
```

---

## 🐛 Troubleshooting Installation

### Problem: "msfconsole: command not found"

**Solution:**
```bash
# Method 1: Install from apt
sudo apt-get install metasploit-framework

# Method 2: From source (if apt fails)
cd /opt
git clone https://github.com/rapid7/metasploit-framework.git
cd metasploit-framework
bundle install
```

### Problem: "apktool: command not found"

**Solution:**
```bash
# Method 1: Install from apt
sudo apt-get install apktool

# Method 2: Manual install
wget https://bitbucket.org/iBotPeaches/apktool/downloads/apktool_2.7.0.jar
sudo mv apktool_2.7.0.jar /usr/local/bin/apktool.jar
echo '#!/bin/bash' | sudo tee /usr/local/bin/apktool
echo 'java -jar /usr/local/bin/apktool.jar "$@"' | sudo tee -a /usr/local/bin/apktool
sudo chmod +x /usr/local/bin/apktool
```

### Problem: "java: command not found"

**Solution:**
```bash
# Install Java Development Kit
sudo apt-get install default-jdk

# Verify
java -version
```

### Problem: Permission denied when running script

**Solution:**
```bash
# Make sure you use sudo
sudo ./hack-android.sh

# Or make it executable first
chmod +x hack-android.sh
sudo ./hack-android.sh
```

### Problem: "No space left on device"

**Solution:**
```bash
# Check disk space
df -h

# Free up space
sudo apt-get clean
sudo apt-get autoclean

# Or you may need larger partition
```

---

## 📊 System Requirements by Feature

### Minimum Requirements
| Feature | RAM | Disk | CPU |
|---------|-----|------|-----|
| Basic setup | 1GB | 300MB | Any |
| Payload generation | 2GB | 500MB | 2+ cores |
| APK embedding | 2GB | 1GB | 2+ cores |

### Recommended Setup
| Feature | RAM | Disk | CPU |
|---------|-----|------|-----|
| Optimal performance | 4GB+ | 2GB+ | 4+ cores |
| Lab environment | 8GB+ | 5GB+ | 4+ cores |

---

## 🔍 Verify Successful Installation

Run this command to verify everything is working:

```bash
sudo ./hack-android.sh
```

You should see:
1. ✅ Legal notice and confirmation prompt
2. ✅ Welcome banner
3. ✅ Internet connectivity check
4. ✅ Dependency checks (all should show ✓)
5. ✅ Main menu with options

---

## 🌐 Network Configuration (for lab)

If using Hack-Android in a penetration testing lab:

### Set up isolated network
```bash
# Configure firewall
sudo iptables -A FORWARD -p tcp --dport 4444 -j ACCEPT
```

### Enable forwarding (if needed)
```bash
sudo sysctl net.ipv4.ip_forward=1
```

---

## 📝 Post-Installation

### 1. Verify functionality

```bash
# Test payload generation
sudo ./hack-android.sh
# Select option 1 and test generating a payload
```

### 2. Check logs

```bash
# View recent logs
tail -f .logs/hack-android.log

# Or check specific errors
grep ERROR .logs/hack-android.log
```

### 3. First lab exercise

```
1. Generate a sample payload
2. Check output directory
3. Verify APK was created
4. Done!
```

---

## 🔄 Updating/Upgrading

### Update the framework

```bash
# Pull latest version
git pull origin main

# Update dependencies
sudo apt-get update
sudo apt-get upgrade
```

### Update Metasploit

```bash
sudo apt-get update
sudo apt-get install --only-upgrade metasploit-framework
```

---

## ❌ Uninstallation

### Remove Hack-Android

```bash
# Just delete the directory
rm -rf hack-android

# Remove dependencies (optional)
sudo apt-get remove metasploit-framework apktool
```

---

## 🆘 Getting Help

### If installation fails:

1. **Check the log file**
   ```bash
   cat .logs/hack-android.log
   ```

2. **Run the self-check**
   ```bash
   sudo ./hack-android.sh
   # Select option 4
   ```

3. **Check individual tools**
   ```bash
   msfvenom --version
   apktool --version
   java -version
   ```

4. **Check system resources**
   ```bash
   df -h          # Disk space
   free -h        # RAM
   uname -a       # OS info
   ```

---

## 📚 Additional Resources

- [Metasploit Installation](https://docs.rapid7.com/metasploit/managing-the-database/)
- [APKTool Documentation](https://ibotpeaches.github.io/Apktool/)
- [Android SDK Setup](https://developer.android.com/studio/install)

---

## ✨ You're Ready!

Once installation is complete, you can:
- Generate Android payloads
- Embed payloads in existing APKs
- Analyze APK files
- Run penetration tests (with authorization)

```bash
sudo ./hack-android.sh
```

Happy hacking! 🎓

---

**Need help?** Check README.md or review the logs in `.logs/`
