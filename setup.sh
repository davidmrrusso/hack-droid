#!/bin/bash
################################################################################
# Hack-Android Framework - Setup Script
# Automatic installation and configuration
################################################################################

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RESET='\033[0m'

# ============================================================================
# FUNCTIONS
# ============================================================================

print_header() {
    echo ""
    echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${RESET}"
    echo -e "${BLUE}║${RESET} $1"
    echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${RESET}"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓${RESET} $1"
}

print_error() {
    echo -e "${RED}✗${RESET} $1"
}

print_info() {
    echo -e "${BLUE}[*]${RESET} $1"
}

print_warn() {
    echo -e "${YELLOW}[!]${RESET} $1"
}

check_root() {
    if [ $EUID -ne 0 ]; then
        print_error "This script must be run as root"
        echo "Usage: sudo ./setup.sh"
        exit 1
    fi
}

check_os() {
    if ! grep -qi "kali\|debian\|ubuntu" /etc/os-release 2>/dev/null; then
        print_warn "This is not a Debian-based system. Some packages may not be available."
        read -p "Continue anyway? (y/N) " -n 1 -r
        echo
        [[ ! $REPLY =~ ^[Yy]$ ]] && exit 1
    fi
}

check_internet() {
    print_info "Checking internet connection..."
    if ping -c 1 8.8.8.8 &> /dev/null; then
        print_success "Internet connection OK"
        return 0
    else
        print_warn "No internet connection detected. Setup may fail."
        read -p "Continue anyway? (y/N) " -n 1 -r
        echo
        [[ ! $REPLY =~ ^[Yy]$ ]] && exit 1
    fi
}

# ============================================================================
# INSTALLATION
# ============================================================================

install_dependencies() {
    print_header "Installing Dependencies"

    print_info "Updating package manager..."
    apt-get update -qq || { print_error "Failed to update package manager"; return 1; }

    local packages=(
        "metasploit-framework"
        "apktool"
        "default-jdk"
        "zipalign"
        "android-framework-res"
        "curl"
        "wget"
    )

    for package in "${packages[@]}"; do
        print_info "Installing $package..."
        if apt-get install -y "$package" > /dev/null 2>&1; then
            print_success "$package installed"
        else
            print_warn "Failed to install $package (may already be installed)"
        fi
    done
}

verify_installation() {
    print_header "Verifying Installation"

    local required=(
        "msfvenom:Metasploit"
        "apktool:APKTool"
        "java:Java"
        "zipalign:Zipalign"
    )

    local missing=0

    for item in "${required[@]}"; do
        local cmd="${item%:*}"
        local name="${item#*:}"

        if command -v "$cmd" &> /dev/null; then
            print_success "$name found"
        else
            print_error "$name NOT found"
            ((missing++))
        fi
    done

    return $missing
}

setup_directories() {
    print_header "Setting Up Directories"

    local dirs=(".logs" "output" "config" "examples" "tests" "docs")

    for dir in "${dirs[@]}"; do
        if [ ! -d "$dir" ]; then
            mkdir -p "$dir"
            print_success "Created directory: $dir"
        else
            print_info "Directory exists: $dir"
        fi
    done
}

setup_permissions() {
    print_header "Setting Up Permissions"

    chmod +x hack-android.sh
    chmod +x modules/*.sh 2>/dev/null || true

    print_success "Scripts are executable"
}

run_test() {
    print_header "Running Quick Test"

    print_info "Testing msfvenom..."
    if msfvenom -p list 2>&1 | grep -q "android"; then
        print_success "msfvenom test OK"
        return 0
    else
        print_error "msfvenom test failed"
        return 1
    fi
}

# ============================================================================
# MAIN SETUP FLOW
# ============================================================================

main() {
    clear

    echo -e "${BLUE}"
    cat << "EOF"
    ╔═══╗ ╔═══╗ ╔═══╗ ╔═══╗ ╔═══╗
    ║ H ║ ║ A ║ ║ C ║ ║ K ║ ║ A ║
    ╚═══╝ ╚═══╝ ╚═══╝ ╚═══╝ ╚═══╝

    Hack-Android Framework Setup
    Educational Android Penetration Testing
EOF
    echo -e "${RESET}"

    # Checks
    check_root
    check_os
    check_internet

    # Setup
    setup_directories
    install_dependencies
    setup_permissions

    # Verify
    if verify_installation; then
        print_header "Installation Complete!"
        print_success "All dependencies installed successfully"
        echo ""
        echo "Next steps:"
        echo "  1. Read START_HERE.md for quick start"
        echo "  2. Run: sudo ./hack-android.sh"
        echo "  3. Follow the menu"
        echo ""
        return 0
    else
        print_header "Installation Incomplete"
        print_warn "Some dependencies failed to install"
        print_info "Please check the errors above and try again"
        echo ""
        echo "Manual installation:"
        echo "  sudo apt-get install metasploit-framework apktool default-jdk zipalign"
        echo ""
        return 1
    fi
}

# ============================================================================
# ENTRY POINT
# ============================================================================

main "$@"
exit $?
