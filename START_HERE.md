# 🚀 START HERE - Hack-Android Framework

**Quick start guide to get running in 2 minutes**

*Educational Framework for ANCIBER - Academia Nacional de Cibersegurança*

---

## ⚡ 2-Minute Setup

### 1. Make scripts executable
```bash
chmod +x hack-android.sh
chmod +x modules/*.sh
```

### 2. Run the framework
```bash
sudo ./hack-android.sh
```

### 3. Follow the menus
The tool will:
- Check your system
- Ask you what to do
- Handle the rest

---

## 📖 Documentation Files

**Read these in order:**

1. **This file** (2 min) ← You are here
2. **README.md** (10 min) - What is this tool?
3. **INSTALL.md** (if issues) - Installation troubleshooting
4. **STUDENT_LAB.md** (30 min) - Complete labs

---

## 🎯 What Can You Do?

### ✅ Generate Android Payloads
```
1. Select "Generate new APK payload"
2. Enter your IP (auto-detected)
3. Select payload type
4. Get your APK in output/
```

### ✅ Backdoor Existing Apps
```
1. Select "Embed payload in existing APK"
2. Pick original app
3. Select payload type
4. Get backdoored APK
```

### ✅ Analyze APK Files
```
1. Select "View APK information"
2. Pick an APK file
3. See package info, size, hash
```

---

## ⚙️ System Requirements

- ✅ Linux (Kali preferred)
- ✅ Root/sudo access
- ✅ Internet connection
- ✅ 2GB RAM
- ✅ 500MB disk space

---

## 🆘 Quick Troubleshooting

### "Command not found" errors?
The tool will auto-install missing tools. Just say yes when prompted.

### "Permission denied"?
Use `sudo`: `sudo ./hack-android.sh`

### Tool not working?
1. Check logs: `cat .logs/hack-android.log`
2. Run check: Select option 4 in menu
3. See INSTALL.md for detailed help

---

## 📚 Next Steps

### For Beginners
1. Read README.md
2. Complete Lab 1 in STUDENT_LAB.md
3. Experiment with framework

### For Students
1. Follow STUDENT_LAB.md (all 4 labs)
2. Create your first payload
3. Analyze APK structure
4. Complete final report

### For Educators
1. Review README.md
2. Prepare lab environment
3. Use STUDENT_LAB.md for classes
4. Check INSTALL.md for setup help

---

## 🎓 Learning Path

```
START HERE
    ↓
Read README.md (10 min)
    ↓
Run Lab 1 (15 min) - Generate payload
    ↓
Run Lab 2 (20 min) - Analyze APK
    ↓
Run Lab 3 (25 min) - Embed payload
    ↓
Run Lab 4 (30 min) - Full pentest
    ↓
Create Report
    ↓
DONE! ✓
```

---

## ⚠️ Important Legal Notice

**This tool is for AUTHORIZED testing ONLY**

- ✅ Use on your own systems
- ✅ Use with written permission
- ✅ Use in lab environments
- ❌ DO NOT hack without permission
- ❌ Unauthorized access is ILLEGAL

---

## 🚀 Let's Go!

```bash
# Ready? Run this:
sudo ./hack-android.sh

# Follow the prompts
# Select what you want to do
# Done!
```

---

**Questions?** Check README.md or INSTALL.md

**Want to learn?** Start with STUDENT_LAB.md

---

## 📋 File Structure Quick Reference

```
hack-android/
├── hack-android.sh      ← Main script (run this!)
├── README.md            ← Full documentation
├── INSTALL.md           ← Installation help
├── START_HERE.md        ← This file
├── modules/             ← Core functionality
├── config/              ← Configuration
├── output/              ← Your generated APKs
├── .logs/               ← Log files
├── docs/
│   └── STUDENT_LAB.md   ← Lab exercises
└── examples/            ← Example scripts
```

---

**Version:** 1.0 Educational Release
**Ready to begin?** → `sudo ./hack-android.sh`

