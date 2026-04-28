#!/bin/bash
################################################################################
# Hack-Android Framework - Utilities Module
# Educational Penetration Testing Tool for Android
#
# Module: utils.sh
# Purpose: Common utilities, logging, colors, validation functions
################################################################################

# Color codes
export RED='\033[0;31m'
export GREEN='\033[0;32m'
export YELLOW='\033[1;33m'
export BLUE='\033[0;34m'
export CYAN='\033[0;36m'
export RESET='\033[0m'

# Logging configuration
LOG_DIR="${LOG_DIR:-.logs}"
LOG_FILE="$LOG_DIR/hack-android.log"
LOG_LEVEL="${LOG_LEVEL:-INFO}"

# ============================================================================
# LOGGING FUNCTIONS
# ============================================================================

init_logging() {
    mkdir -p "$LOG_DIR"
    touch "$LOG_FILE"
}

log() {
    local level=$1
    shift
    local message="$@"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    echo "[$timestamp] [$level] $message" >> "$LOG_FILE"

    case "$level" in
        DEBUG)   echo -e "${CYAN}[DEBUG]${RESET} $message" ;;
        INFO)    echo -e "${BLUE}[INFO]${RESET} $message" ;;
        SUCCESS) echo -e "${GREEN}[✓]${RESET} $message" ;;
        WARN)    echo -e "${YELLOW}[!]${RESET} $message" ;;
        ERROR)   echo -e "${RED}[✗]${RESET} $message" >&2 ;;
    esac
}

debug()   { log "DEBUG" "$@"; }
info()    { log "INFO" "$@"; }
success() { log "SUCCESS" "$@"; }
warn()    { log "WARN" "$@"; }
error()   { log "ERROR" "$@"; }

# ============================================================================
# VALIDATION FUNCTIONS
# ============================================================================

validate_ip() {
    local ip=$1
    if [[ $ip =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]; then
        IFS='.' read -r a b c d <<< "$ip"
        if (( a <= 255 && b <= 255 && c <= 255 && d <= 255 )); then
            return 0
        fi
    fi
    error "Invalid IP: $ip"
    return 1
}

validate_port() {
    local port=$1
    if [[ $port =~ ^[0-9]+$ ]] && (( port >= 1 && port <= 65535 )); then
        return 0
    fi
    error "Invalid port: $port (must be 1-65535)"
    return 1
}

validate_apk() {
    local apk=$1
    if [ ! -f "$apk" ]; then
        error "APK file not found: $apk"
        return 1
    fi
    if [ "${apk##*.}" != "apk" ]; then
        error "Not an APK file: $apk"
        return 1
    fi
    return 0
}

# ============================================================================
# NETWORKING FUNCTIONS
# ============================================================================

check_internet() {
    info "Checking internet connection..."
    if ping -c 1 8.8.8.8 &> /dev/null; then
        success "Internet connected"
        return 0
    else
        warn "No internet connection (some features may not work)"
        return 1
    fi
}

get_local_ip() {
    local ip=$(hostname -I 2>/dev/null | awk '{print $1}')
    echo "${ip:-127.0.0.1}"
}

get_public_ip() {
    local ip=$(curl -s https://api.ipify.org 2>/dev/null || echo "N/A")
    echo "$ip"
}

# ============================================================================
# FILE SYSTEM FUNCTIONS
# ============================================================================

ensure_dir() {
    local dir=$1
    if [ ! -d "$dir" ]; then
        info "Creating directory: $dir"
        mkdir -p "$dir" || { error "Failed to create $dir"; return 1; }
    fi
}

cleanup_temp() {
    if [ -d "${TEMP_DIR}" ]; then
        info "Cleaning up temporary files..."
        rm -rf "${TEMP_DIR}"
    fi
}

# ============================================================================
# UI FUNCTIONS
# ============================================================================

print_header() {
    local title="$1"
    echo ""
    echo -e "${CYAN}╔════════════════════════════════════════════════════════════╗${RESET}"
    echo -e "${CYAN}║${RESET} $title"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════════╝${RESET}"
    echo ""
}

print_banner() {
    clear
    echo -e "${CYAN}"
    cat << "EOF"
    ╔═══╗ ╔═══╗ ╔═══╗ ╔═══╗ ╔═══╗
    ║ H ║ ║ A ║ ║ C ║ ║ K ║ ║ A ║
    ╚═══╝ ╚═══╝ ╚═══╝ ╚═══╝ ╚═══╝

    Hack-Android Framework v1.0
    Educational Android Penetration Testing

    For Authorized Testing Only
EOF
    echo -e "${RESET}"
}

press_enter() {
    echo ""
    read -p "Press Enter to continue..." -r
}

# ============================================================================
# SPINNER ANIMATION
# ============================================================================

spinner() {
    local pid=$1
    local chars=( '⠋' '⠙' '⠹' '⠸' '⠼' '⠴' '⠦' '⠧' '⠇' '⠏' )
    local delay=0.1

    while kill -0 "$pid" 2>/dev/null; do
        for char in "${chars[@]}"; do
            printf "\r${BLUE}[%s]${RESET} Processing..." "$char"
            sleep $delay
        done
    done
    printf "\r${GREEN}[✓]${RESET} Done\n"
}

# ============================================================================
# MENU FUNCTIONS
# ============================================================================

menu_select() {
    local prompt="$1"
    shift
    local options=("$@")

    echo ""
    echo -e "${CYAN}$prompt${RESET}"
    echo ""

    for i in "${!options[@]}"; do
        echo "  $(( i + 1 ))) ${options[$i]}"
    done
    echo ""
    read -p "Select [1-${#options[@]}]: " -r selection

    if [[ $selection =~ ^[0-9]+$ ]] && (( selection >= 1 && selection <= ${#options[@]} )); then
        echo "${options[$((selection-1))]}"
        return 0
    else
        error "Invalid selection"
        return 1
    fi
}

# ============================================================================
# CONFIRMATION
# ============================================================================

confirm() {
    local prompt="$1"
    echo ""
    read -p "$(echo -e ${YELLOW})$prompt (y/N): $(echo -e ${RESET})" -r -n 1
    echo ""
    [[ $REPLY =~ ^[Yy]$ ]] && return 0 || return 1
}

# ============================================================================
# EXPORTS
# ============================================================================

export -f log debug info success warn error
export -f validate_ip validate_port validate_apk
export -f check_internet get_local_ip get_public_ip
export -f ensure_dir cleanup_temp print_header print_banner
export -f menu_select confirm spinner

init_logging
