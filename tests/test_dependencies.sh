#!/bin/bash
################################################################################
# Hack-Android Tests - Dependencies Test
#
# Validates that all required dependencies are installed
################################################################################

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RESET='\033[0m'

PASS=0
FAIL=0

# ============================================================================
# TEST FUNCTIONS
# ============================================================================

test_command() {
    local cmd=$1
    local name=$2

    printf "Testing %-20s ... " "$name"

    if command -v "$cmd" &> /dev/null; then
        echo -e "${GREEN}PASS${RESET}"
        ((PASS++))
    else
        echo -e "${RED}FAIL${RESET}"
        ((FAIL++))
    fi
}

test_java_version() {
    printf "Testing %-20s ... " "Java Version"

    if java -version 2>&1 | grep -q "version"; then
        local version=$(java -version 2>&1 | grep "version" | head -1)
        echo -e "${GREEN}PASS${RESET} ($version)"
        ((PASS++))
    else
        echo -e "${RED}FAIL${RESET}"
        ((FAIL++))
    fi
}

test_apktool_version() {
    printf "Testing %-20s ... " "APKTool Version"

    if apktool --version 2>&1 | grep -q "apktool"; then
        local version=$(apktool --version 2>&1)
        echo -e "${GREEN}PASS${RESET} ($version)"
        ((PASS++))
    else
        echo -e "${RED}FAIL${RESET}"
        ((FAIL++))
    fi
}

test_msfvenom_payloads() {
    printf "Testing %-20s ... " "MSFVenom Payloads"

    if msfvenom -p list 2>&1 | grep -q "android"; then
        local count=$(msfvenom -p list 2>&1 | grep -c "android")
        echo -e "${GREEN}PASS${RESET} ($count Android payloads)"
        ((PASS++))
    else
        echo -e "${RED}FAIL${RESET}"
        ((FAIL++))
    fi
}

test_zipalign_version() {
    printf "Testing %-20s ... " "Zipalign Version"

    if zipalign -v 4 /dev/null /dev/null 2>&1 | grep -q "4 bytes"; then
        echo -e "${GREEN}PASS${RESET}"
        ((PASS++))
    else
        echo -e "${RED}FAIL${RESET}"
        ((FAIL++))
    fi
}

# ============================================================================
# OPTIONAL TESTS
# ============================================================================

test_optional() {
    printf "Testing %-20s ... " "AAPT"
    if command -v aapt &> /dev/null; then
        echo -e "${GREEN}FOUND${RESET}"
    else
        echo -e "${YELLOW}MISSING${RESET} (optional)"
    fi

    printf "Testing %-20s ... " "ADB"
    if command -v adb &> /dev/null; then
        echo -e "${GREEN}FOUND${RESET}"
    else
        echo -e "${YELLOW}MISSING${RESET} (optional)"
    fi
}

# ============================================================================
# DISK SPACE TEST
# ============================================================================

test_disk_space() {
    printf "Testing %-20s ... " "Disk Space"

    local available=$(df . | tail -1 | awk '{print $4}')
    available=$((available / 1024))  # Convert to MB

    if [ "$available" -gt 500 ]; then
        echo -e "${GREEN}PASS${RESET} (${available}MB available)"
        ((PASS++))
    else
        echo -e "${YELLOW}WARN${RESET} (${available}MB available - minimum 500MB recommended)"
        ((FAIL++))
    fi
}

# ============================================================================
# INTERNET TEST
# ============================================================================

test_internet() {
    printf "Testing %-20s ... " "Internet Connection"

    if ping -c 1 8.8.8.8 &> /dev/null; then
        echo -e "${GREEN}PASS${RESET}"
        ((PASS++))
    else
        echo -e "${YELLOW}WARN${RESET} (no connection)"
    fi
}

# ============================================================================
# MAIN TEST RUNNER
# ============================================================================

main() {
    clear

    echo -e "${BLUE}"
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║  Hack-Android Dependency Tests                            ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo -e "${RESET}"
    echo ""

    # Required dependencies
    echo "Required Dependencies:"
    test_command "msfvenom" "MSFVenom"
    test_command "apktool" "APKTool"
    test_command "java" "Java"
    test_command "zipalign" "Zipalign"

    echo ""
    test_java_version
    test_apktool_version
    test_msfvenom_payloads
    test_zipalign_version

    # System tests
    echo ""
    echo "System Tests:"
    test_disk_space
    test_internet

    # Optional
    echo ""
    echo "Optional Components:"
    test_optional

    # Summary
    echo ""
    echo "════════════════════════════════════════════════════════════"
    echo "Test Results:"
    echo -e "  ${GREEN}Passed: $PASS${RESET}"
    echo -e "  ${RED}Failed: $FAIL${RESET}"
    echo "════════════════════════════════════════════════════════════"
    echo ""

    if [ $FAIL -eq 0 ]; then
        echo -e "${GREEN}All tests passed! System is ready.${RESET}"
        return 0
    else
        echo -e "${RED}Some tests failed. Please fix the issues above.${RESET}"
        return 1
    fi
}

main "$@"
