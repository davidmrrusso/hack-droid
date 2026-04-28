# Hack-Android - Quick Start Guide

**Get running in 2 minutes**

---

## Step 1: Automatic Setup (Recommended)

```bash
# Go to the hack-android directory
cd hack-android

# Run the automatic setup
sudo ./setup.sh
```

This will:
- Check if you're running Linux
- Install all required dependencies
- Create necessary directories
- Verify everything works

---

## Step 2: Run the Framework

```bash
# Start the main application
sudo ./hack-android.sh
```

You'll see a menu with options:
```
1) Generate new APK payload
2) Embed payload in existing APK
3) View APK information
4) System status & check dependencies
5) View logs
6) Exit
```

---

## Step 3: Try an Example

```bash
# Go to examples directory
cd examples

# Run example 1: Generate a basic payload
bash example1_basic_payload.sh

# Run example 2: Analyze an APK
bash example2_analyze_apk.sh ../output/example_payload.apk

# Run example 3: Embed a payload
bash example3_embed_payload.sh ../output/example_payload.apk

# Run example 4: Batch generate payloads
bash example4_batch_generation.sh
```

---

## Step 4: Run Tests

```bash
# Go to tests directory
cd tests

# Run all tests
bash run_all_tests.sh

# Or run dependencies test only
bash test_dependencies.sh
```

---

## What Each Option Does

### Option 1: Generate APK Payload
Creates a brand new APK file with a reverse shell or meterpreter payload.

**Use when:** You want to create a payload from scratch

**Steps:**
1. Enter your local IP (auto-detected)
2. Enter a port to listen on (default: 4444)
3. Select payload type (TCP, HTTP, HTTPS)
4. Wait for generation
5. APK is saved in `output/` directory

### Option 2: Embed Payload in APK
Takes an existing APK and injects a payload into it, making it look like the original app.

**Use when:** You want to backdoor an existing application

**Steps:**
1. Provide path to original APK
2. Enter your IP and port
3. Select payload type
4. Wait for embedding
5. Backdoored APK is saved in `output/` directory

### Option 3: View APK Information
Shows detailed information about any APK file.

**Use when:** You want to analyze or understand an APK

**Displays:**
- File size and hash
- Package name
- Permissions
- Files inside
- Structure

### Option 4: System Status
Checks if all required tools are installed and working.

**Use when:** Something isn't working or you want to verify installation

**Checks:**
- Metasploit Framework
- APKTool
- Java
- Zipalign
- Internet connectivity
- Disk space

---

## Directory Structure

```
hack-android/
├── hack-android.sh      ← Main application (run this)
├── setup.sh            ← Automatic setup script
├── README.md           ← Full documentation
├── START_HERE.md       ← Getting started
├── QUICKSTART.md       ← This file
├── INSTALL.md          ← Installation details
├── modules/            ← Core functionality
│   ├── utils.sh
│   ├── dependencies.sh
│   └── payloads.sh
├── config/             ← Configuration files
├── output/             ← Your generated APKs (created after first use)
├── .logs/              ← Log files (created automatically)
├── examples/           ← Ready-to-run example scripts
│   ├── example1_basic_payload.sh
│   ├── example2_analyze_apk.sh
│   ├── example3_embed_payload.sh
│   └── example4_batch_generation.sh
├── tests/              ← Test scripts
│   ├── test_dependencies.sh
│   └── run_all_tests.sh
└── docs/               ← Detailed documentation
    └── STUDENT_LAB.md  ← Lab exercises with assignments
```

---

## Requirements

- **OS:** Linux (Kali Linux recommended, also works on Debian/Ubuntu)
- **Access:** Root/sudo privileges
- **Internet:** Required for installation
- **RAM:** Minimum 2GB
- **Disk Space:** Minimum 500MB free

---

## Troubleshooting

### "sudo: ./setup.sh: command not found"
```bash
# Make sure you're in the right directory
cd hack-android

# Make the script executable
chmod +x setup.sh

# Run it
sudo ./setup.sh
```

### "msfvenom: command not found"
```bash
# Install Metasploit
sudo apt-get update
sudo apt-get install metasploit-framework

# Or run setup.sh again
sudo ./setup.sh
```

### "apktool: command not found"
```bash
# Install APKTool
sudo apt-get install apktool

# Or run setup.sh again
sudo ./setup.sh
```

### "Permission denied"
Make sure to use `sudo`:
```bash
sudo ./hack-android.sh
```

### Generated APK is empty or won't install
1. Check internet connection
2. Verify Metasploit is installed: `which msfvenom`
3. Check logs: `cat .logs/hack-android.log`
4. Try again with different payload type

---

## Learning Path

### For Beginners (1-2 hours)
1. Read this file (5 min)
2. Run `sudo ./setup.sh` (5-10 min)
3. Run Example 1 (5 min)
4. Read START_HERE.md (5 min)
5. Try the main menu

### For Students (3-4 hours)
1. Complete Quick Start above
2. Do Examples 1-4
3. Run all tests
4. Start with Lab 1 in docs/STUDENT_LAB.md
5. Complete all 4 labs

### For Instructors
1. Follow the student path
2. Review docs/STUDENT_LAB.md for lab structure
3. Prepare lab environment
4. Set up one working copy as reference

---

## Important Notes

⚠️ **Legal Reminder:**
- This tool is for authorized testing ONLY
- You must have written permission to test any system
- Unauthorized access is ILLEGAL
- Always use in authorized lab environments

✅ **Best Practices:**
- Always test in isolated networks first
- Document what you do
- Keep backups of original APKs
- Clean up temporary files
- Review generated files before use

---

## Next Steps

1. **Installation:** `sudo ./setup.sh`
2. **Verification:** `bash tests/run_all_tests.sh`
3. **Learn:** Read START_HERE.md
4. **Practice:** Run examples
5. **Deep Dive:** Complete STUDENT_LAB.md exercises

---

## Getting Help

1. **Basic questions:** Check START_HERE.md
2. **Installation issues:** See INSTALL.md
3. **Learning:** Read docs/STUDENT_LAB.md
4. **System issues:** Run `bash tests/test_dependencies.sh`
5. **Logs:** Check `.logs/hack-android.log`

---

**Ready to start?**

```bash
cd hack-android
sudo ./setup.sh
sudo ./hack-android.sh
```

That's it! Follow the menu.
