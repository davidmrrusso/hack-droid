# 🎓 Hack-Android Framework v1.0

**Educational Android Penetration Testing Framework**

*Developed for ANCIBER - Academia Nacional de Cibersegurança*

A simple, modular, and educational tool for learning Android security and penetration testing.

---

## ⚠️ Legal Notice

**This tool is for AUTHORIZED security testing and educational purposes ONLY.**

- ✅ Use on systems you own
- ✅ Use with explicit written permission
- ✅ Use in controlled lab environments
- ❌ DO NOT use on systems without authorization
- ❌ DO NOT engage in illegal hacking
- ❌ DO NOT use for malicious purposes

**Unauthorized access to computer systems is ILLEGAL.**

---

## 📋 What is Hack-Android?

Hack-Android is an educational framework that teaches:
- Android application security
- Penetration testing concepts
- Payload generation and injection
- APK manipulation and analysis
- Metasploit integration

It's designed to be **simple to use** and **easy to understand** for students and security professionals.

---

## 🚀 Quick Start (5 minutes)

### 1. Prerequisites
```bash
# You need:
# - Kali Linux or similar penetration testing distribution
# - Root access (sudo)
# - Internet connection
```

### 2. Installation
```bash
# Download or extract the framework
cd hack-android

# Make it executable
chmod +x hack-android.sh modules/*.sh

# Run it (requires root)
sudo ./hack-android.sh
```

### 3. First Use
```
1. The tool checks all dependencies
2. It will auto-install missing tools (with your confirmation)
3. A menu appears - select what you want to do
4. Follow the prompts
```

---

## 📖 Features

### ✅ Generate APK Payloads
Create Android applications with reverse shells or meterpreter shells.

```bash
Example:
  Payload Type: android/meterpreter/reverse_tcp
  LHOST: 192.168.1.100
  LPORT: 4444
  Output: evil.apk
```

### ✅ Embed Payloads
Inject a payload into an existing Android APK to create a backdoored version.

```bash
Example:
  Original APK: Instagram.apk
  Payload: android/shell/reverse_tcp
  Output: Instagram-backdoored.apk
```

### ✅ APK Information
View details about any APK file (package name, size, hash, etc.)

### ✅ System Status
Check if all required tools are installed and working.

---

## 📚 How to Use (Step by Step)

### Scenario 1: Generate a Fresh Payload
```
1. Run: sudo ./hack-android.sh
2. Select option: "1) Generate new APK payload"
3. Enter your local IP (or press Enter for auto-detect)
4. Enter listen port (default: 4444)
5. Enter output filename (default: payload)
6. Select a payload type
7. Wait for generation
8. Your APK is in: output/payload.apk
```

### Scenario 2: Backdoor an Existing App
```
1. Run: sudo ./hack-android.sh
2. Select option: "2) Embed payload in existing APK"
3. Enter path to original APK (e.g., facebook.apk)
4. Enter your listener IP
5. Enter listener port
6. Select payload type
7. Wait for embedding
8. Your backdoored APK is in: output/backdoored.apk
```

### Scenario 3: Check System
```
1. Run: sudo ./hack-android.sh
2. Select option: "4) System status & check dependencies"
3. See what tools are installed
4. Auto-install missing ones (if confirmed)
```

---

## 🏗️ Project Structure

```
hack-android/
├── hack-android.sh          # Main script (entry point)
├── modules/
│   ├── utils.sh             # Common utilities & logging
│   ├── dependencies.sh       # Dependency checking
│   └── payloads.sh          # Payload generation
├── config/
│   └── defaults.conf        # Configuration file
├── output/                  # Generated APKs go here
├── .logs/                   # Log files
├── docs/                    # Documentation
├── examples/                # Example scripts
└── tests/                   # Test scripts
```

---

## 🔧 Module System

The framework is built with **modular design** for easy understanding:

### utils.sh (Utilities)
Provides common functions used by all modules:
- Logging (with colors)
- Input validation
- User interface elements

### dependencies.sh (Dependencies)
Checks and installs required tools:
- Metasploit Framework
- APKTool
- Java
- Zipalign
- Android tools

### payloads.sh (Payloads)
Handles all payload-related operations:
- Payload selection
- APK generation
- Payload injection
- APK information

---

## 📋 Prerequisites

### Required Tools
- **Metasploit Framework** - Payload generation (msfvenom)
- **APKTool** - APK manipulation
- **Java** - Required for APKTool and Metasploit
- **Zipalign** - APK alignment

### Optional Tools
- **aapt/aapt2** - For detailed APK analysis
- **adb** - For connecting to Android devices

### System Requirements
- Linux-based OS (Kali Linux recommended)
- Root access
- 2GB+ RAM
- 500MB+ free disk space
- Internet connection

---

## ⚡ Common Errors & Solutions

### Error: "msfconsole not found"
```bash
Solution: Install Metasploit Framework
sudo apt-get update
sudo apt-get install metasploit-framework
```

### Error: "apktool not found"
```bash
Solution: Install APKTool
sudo apt-get install apktool
```

### Error: "Invalid IP address"
```bash
Solution: Use valid IPv4 format (e.g., 192.168.1.100)
```

### Error: "Permission denied"
```bash
Solution: Run with sudo
sudo ./hack-android.sh
```

### Error: "APK file not found"
```bash
Solution: Use full path or relative path
Example: /home/user/apps/facebook.apk
```

---

## 🎯 Lab Exercises for Students

### Exercise 1: Basic Payload Generation
**Objective:** Learn how to create a simple reverse shell

```
1. Generate a fresh payload with:
   - Payload: android/shell/reverse_tcp
   - LHOST: Your IP
   - LPORT: 4444
2. Check file size and hash
3. Analyze what was created
```

### Exercise 2: Payload Embedding
**Objective:** Understand how to backdoor existing applications

```
1. Download a simple test APK
2. Embed a meterpreter payload
3. Compare original vs backdoored
4. Analyze file differences
```

### Exercise 3: APK Analysis
**Objective:** Learn to gather information from APKs

```
1. Extract an APK's package name
2. Check file permissions
3. View manifest information
4. Identify suspicious behaviors
```

### Exercise 4: Full Pentest Simulation
**Objective:** Complete penetration testing workflow

```
1. Generate payload
2. Create listener (Metasploit)
3. (Simulate) Deliver payload to target
4. (Simulate) Gain shell access
5. Document findings
```

---

## 🔐 Security Best Practices

### When Using This Tool

✅ **DO:**
- Use in isolated lab environments
- Document all testing
- Get written permission first
- Use with VPN/isolated networks
- Keep audit logs
- Inform system owners

❌ **DON'T:**
- Test without permission
- Use on production systems
- Leave payloads on systems
- Share generated APKs publicly
- Disable security tools
- Test on other people's devices

---

## 📖 Learning Resources

### Android Security
- [OWASP Android Security](https://owasp.org/www-project-mobile-top-10/)
- [Android Official Security Guide](https://developer.android.com/training/articles/security-tips)

### Metasploit
- [Metasploit Documentation](https://docs.rapid7.com/metasploit/)
- [msfvenom Guide](https://www.offensive-security.com/metasploit-unleashed/)

### Penetration Testing
- [PTES (Penetration Testing Execution Standard)](http://www.pentest-standard.org/)
- [OWASP Testing Guide](https://owasp.org/www-project-web-security-testing-guide/)

---

## 💬 Troubleshooting

### Issue: Slow payload generation
**Solution:** Your internet connection is slow. Be patient or check connectivity.

### Issue: APK won't install on Android
**Solution:** May be due to:
- Android version incompatibility
- Signature requirements
- Permission issues

### Issue: Listener doesn't receive connection
**Solution:** Check:
- Firewall rules
- Network connectivity
- LHOST/LPORT configuration
- Android device network

---

## 📞 Support

### Getting Help
1. Check this README
2. Review the logs: `tail -f .logs/hack-android.log`
3. Check module documentation in `docs/`
4. Run system check: Select option 4 in menu

### Reporting Issues
When reporting issues, include:
- Error message
- System info (OS, version)
- Steps to reproduce
- Relevant log entries

---

## 🎓 Educational Objectives

After completing labs with Hack-Android, students should understand:

✅ Android application architecture
✅ Security vulnerabilities in mobile apps
✅ Payload generation and customization
✅ APK injection and modification
✅ Penetration testing methodology
✅ Ethical hacking principles
✅ Legal and responsible disclosure

---

## 📝 License & Attribution

**Hack-Android Framework v1.0**

Built as an educational tool for authorized security testing.

### Original Framework
- Based on Evil-Droid
- Refactored for education
- Modular architecture
- Enhanced documentation

### Components Used
- Metasploit Framework (Rapid7)
- APKTool (iBotPeaches)
- Android SDK Tools

---

## 🚀 Next Steps

1. **Install:** Follow the Quick Start section
2. **Learn:** Complete the lab exercises
3. **Practice:** Run it in a lab environment
4. **Master:** Understand each module
5. **Contribute:** Improve the tool for others

---

## ⚖️ Legal Disclaimer

This tool is provided AS-IS for educational and authorized security testing purposes only. Users are responsible for any misuse. Unauthorized access to computer systems is illegal and may result in civil and criminal penalties.

By using this tool, you agree to use it responsibly and legally.

---

**Happy Learning! 🎓**

For more information, see the `docs/` directory.

---

**Version:** 1.0
**Last Updated:** 2024-04-28
**Status:** Educational Release
