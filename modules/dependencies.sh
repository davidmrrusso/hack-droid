#!/bin/bash
################################################################################
# Hack-Android Framework - Dependencies Module
#
# Module: dependencies.sh
# Purpose: Check and install required dependencies
################################################################################

source modules/utils.sh

# ============================================================================
# DEPENDENCY LISTS
# ============================================================================

declare -A REQUIRED_DEPS=(
    [msfconsole]="Metasploit Framework"
    [apktool]="APKTool"
    [java]="Java Runtime"
    [zipalign]="Zip Align"
)

declare -A OPTIONAL_DEPS=(
    [adb]="Android Debug Bridge"
    [aapt]="Android Asset Packaging Tool"
)

# ============================================================================
# DEPENDENCY CHECKING
# ============================================================================

check_single_dependency() {
    local cmd=$1
    local name=$2

    if command -v "$cmd" &> /dev/null; then
        success "$name found"
        return 0
    else
        error "$name not found"
        return 1
    fi
}

check_all_required() {
    print_header "Checking Required Dependencies"
    local missing=0

    for cmd in "${!REQUIRED_DEPS[@]}"; do
        if ! check_single_dependency "$cmd" "${REQUIRED_DEPS[$cmd]}"; then
            ((missing++))
        fi
    done

    if [ $missing -gt 0 ]; then
        error "Missing $missing required dependencies!"
        return 1
    fi

    success "All required dependencies found"
    return 0
}

check_optional_deps() {
    print_header "Checking Optional Dependencies"

    for cmd in "${!OPTIONAL_DEPS[@]}"; do
        check_single_dependency "$cmd" "${OPTIONAL_DEPS[$cmd]}" || true
    done
}

# ============================================================================
# INSTALLATION
# ============================================================================

install_metasploit() {
    info "Installing Metasploit Framework..."
    apt-get update -y && apt-get install -y metasploit-framework
    if [ $? -eq 0 ]; then
        success "Metasploit installed"
        return 0
    else
        error "Failed to install Metasploit"
        return 1
    fi
}

install_apktool() {
    info "Installing APKTool..."
    apt-get install -y apktool
    if [ $? -eq 0 ]; then
        success "APKTool installed"
        return 0
    else
        error "Failed to install APKTool"
        return 1
    fi
}

install_missing() {
    print_header "Auto-Install Missing Dependencies"

    if ! confirm "Install missing dependencies?"; then
        warn "Skipping installation"
        return 1
    fi

    for cmd in "${!REQUIRED_DEPS[@]}"; do
        if ! command -v "$cmd" &> /dev/null; then
            case "$cmd" in
                msfconsole) install_metasploit ;;
                apktool) install_apktool ;;
                java) apt-get install -y default-jdk ;;
                zipalign) apt-get install -y zipalign ;;
            esac
        fi
    done

    check_all_required
}

# ============================================================================
# SERVICES CHECK
# ============================================================================

check_services() {
    print_header "Checking Services"

    for service in apache2 postgresql; do
        if systemctl is-active --quiet "$service" 2>/dev/null; then
            success "$service is running"
        else
            warn "$service is not running (may be needed later)"
        fi
    done
}

# ============================================================================
# PREFLIGHT CHECK
# ============================================================================

preflight_check() {
    print_header "Preflight Checks"

    check_all_required || {
        warn "Some required dependencies are missing"
        if ! install_missing; then
            error "Cannot continue without required dependencies"
            return 1
        fi
    }

    check_optional_deps
    check_services

    success "Preflight checks completed"
    return 0
}

# ============================================================================
# EXPORTS
# ============================================================================

export -f check_all_required check_optional_deps check_services preflight_check
